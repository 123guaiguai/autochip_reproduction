import os
from abc import ABC, abstractmethod

## OPENAI
import openai

## ANTHROPIC
from anthropic import Anthropic
from anthropic import AsyncAnthropic, HUMAN_PROMPT, AI_PROMPT

## GEMINI
import google.generativeai as genai

## HUMAN INPUT
import subprocess
import tempfile

## GENERAL AUTOCHIP
from conversation import Conversation
import regex as re


# Abstract Large Language Model
# Defines an interface for using different LLMs so we can easily swap them out
class AbstractLLM(ABC):
    """Abstract Large Language Model."""

    def __init__(self):
        pass

    @abstractmethod
    def generate(self, conversation: Conversation, num_candidates=1):
        """Generate a response based on the given conversation."""
        pass


class ChatGPT(AbstractLLM):
    """ChatGPT Large Language Model."""

    def __init__(self, model_id="gpt-3.5-turbo-16k"):
        super().__init__()
        openai.api_key=os.environ['OPENAI_API_KEY']
        self.client = openai.OpenAI()
        self.model_id = model_id

    def generate(self, conversation: Conversation, num_candidates=1):
        messages = [{"role" : msg["role"], "content" : msg["content"]} for msg in conversation.get_messages()]


        #print(f"model_id: {self.model_id}")
        #print(f"messages: {messages}")
        #print(f"num_candidates: {num_candidates}")

        response = self.client.chat.completions.create(
            model=self.model_id,
            n=num_candidates,
            messages = messages,
        )

        return [c.message.content for c in response.choices]

## TODO: Upgrade to/split off Claude3
class Claude(AbstractLLM):
    """Claude Large Language Model."""

    def __init__(self, model_id="claude-2"):
        super().__init__()
        self.anthropic = Anthropic(
            api_key=os.environ['ANTHROPIC_API_KEY'],
        )
        self.model_id = model_id

    def generate(self,  conversation: Conversation, num_candidates=1):
        messages = conversation.get_messages()
        system = next((item for item in messages if item["role"] == "system"), None)
        messages = [item for item in messages if item["role"] != "system"]

        responses = []
        for n in range(num_candidates):
            completion = self.anthropic.messages.create(
                model=self.model_id,
                messages=messages,
                system=system["content"] if system else "",
                max_tokens=3000,
            )

            responses.append(completion.content[0].text)
        return responses

class Gemini(AbstractLLM):
    """Gemini Large Language Model."""

    def __init__(self, model_id="gemini-pro"):
        super().__init__()
        genai.configure(api_key=os.getenv('GEMINI_API_KEY'))
        self.model = genai.GenerativeModel(model_id)

    def generate(self, conversation: Conversation, num_candidates=1):
        conv_messages = conversation.get_messages()

        messages = [{"role" : msg["role"], "parts" : [msg["content"]]} for msg in conv_messages]

        # Gemini functions don't allow two consecutive user messages, and has no system message, so we need to merge a system message with a user message if one is available. This *should* only happen with the initial prompt.
        for i in range(len(messages)):
            if i >= len(messages) - 1:
                break
            elif messages[i]["role"] == "system":
                if messages[i+1]["role"] == "user":
                    messages[i+1]["parts"].insert(0, messages[i]["parts"][0])
                    del messages[i]
                else:
                    messages[i]["role"] = "user"
            elif messages[i]["role"] == "assistant":
                messages[i]["role"] = "model"

        if messages[-1]["role"] == "system":
            messages[-1]["role"] = "user"


        #responses = self.model.generate_content(messages, generation_config=genai.GenerationConfig(candidate_count=num_candidates)) ## USE ONCE MULTIPLE CANDIDATES IS SUPPORTED
        responses = []
        for n in range(num_candidates):
            responses.append(self.model.generate_content(messages).candidates[0].content.parts[0].text)
        return responses
        #return [c.content.parts[0].text for c in response.candidates]

class CodeLlama(AbstractLLM):
    """CodeLlama Large Language Model."""

    def __init__(self, model_id="codellama/CodeLlama-13b-hf"):
        super().__init__()

        # Lazy import for heavy dependencies
        from transformers import AutoTokenizer, AutoModelForCausalLM
        import torch

        self.model_id = model_id

        self.tokenizer = AutoTokenizer.from_pretrained("codellama/CodeLlama-34b-Instruct-hf")
        self.model = AutoModelForCausalLM.from_pretrained("codellama/CodeLlama-34b-Instruct-hf", device_map="auto", torch_dtype="auto")

    def _format_prompt(self, conversation: Conversation) -> str:
        # Extract the system prompt, initial user prompt, and the most recent user prompt and answer.
        messages = conversation.get_messages()

        prompt = ""


        user_message=""
        systemp_prompt = ""
        answer_message=""

        for message in messages:
            # Append system messages with the "<<SYS>>" tags
            if message['role'] == 'system':
                #system_prompt = message['content']
                prompt += f"<<SYS>>\n{message['content']}\n<</SYS>>\n\n"
            # Append user messages with the "Human" prefix
            elif message['role'] == 'user':
                user_message = message['content']
                prompt += f"<s>[INST] {user_message.strip()} [/INST] "
            # Append assistant messages with the "Assistant" prefix wrapped with [INST] tags
            elif message['role'] == 'assistant':
                prompt += f"{message['content']}"
                #answer_message = message['content']

            #context = f"<<SYS>>\n{system_prompt}\n<</SYS>>\n\n{user_message}"
            #prompt += f"<s>[INST] {context} [/INST] {answer_message}"

        print(prompt)


        return prompt

    def _format_prompt_donotuse(self, conversation: Conversation) -> str:
        # Extract the system prompt, initial user prompt, and the most recent user prompt and answer.
        messages = conversation.get_messages()

        # Extract the initial system message
        system_prompt = [msg['content'] for msg in messages if msg['role'] == 'system'][0]

        # Extract the user and assistant messages
        user_messages = [msg['content'] for msg in messages if msg['role'] == 'user']
        assistant_messages = [msg['content'] for msg in messages if msg['role'] == 'assistant']

        # If there are multiple user messages, only take the last one for the prompt
        most_recent_user_prompt = user_messages[-1]

        # If there are assistant messages, consider the last assistant message as the answer
        # to the most recent user message
        if assistant_messages:
            most_recent_answer = assistant_messages[-1]
            prompt = f"<<SYS>>\n{system_prompt}\n<</SYS>>\n\n{most_recent_user_prompt.strip()}"
            prompt += f"<s>[INST] {most_recent_answer.strip()} [/INST]"
        else:
            prompt = f"<<SYS>>\n{system_prompt}\n<</SYS>>\n\n{most_recent_user_prompt.strip()}"

        return prompt

    def generate(self, conversation: Conversation, num_candidates=1):

        # Prepare the prompt using the method we created
        prompt = self._format_prompt(conversation)

        inputs = self.tokenizer(prompt, return_tensors="pt").to("cuda")

        responses = []
        for n in range(num_candidates):
            output = self.model.generate(
                inputs["input_ids"],
                max_new_tokens=3000,
                do_sample=True,
                top_p=0.9,
                temperature=0.1,
            )

            # Move the output tensor to the CPU
            output = output[0].to("cpu")
            # Decode the output to get the generated text
            decoded_output = self.tokenizer.decode(output)

            # Extract only the generated response
            response = decoded_output.split("[/INST]")[-1].strip()
            responses.append(response)

        #response = find_verilog_modules(decoded_output)[-1]

        #print('RESPONSE START')
        #print('\n'.join(find_verilog_modules(response)))
        #print('RESPONSE END')
        return responses


class SiliconFlow(AbstractLLM):
    """SiliconFlow Large Language Model (supports DeepSeek, Qwen, etc.)"""

    def __init__(self, model_id="deepseek-ai/DeepSeek-V3", base_url="https://api.siliconflow.cn/v1"):
        super().__init__()
        # API key should be loaded from environment variable or config file
        api_key = os.environ.get('SILICONFLOW_API_KEY', '')
        if not api_key:
            raise ValueError("SILICONFLOW_API_KEY environment variable not set")
        
        self.client = openai.OpenAI(
            api_key=api_key,
            base_url=base_url
        )
        self.model_id = model_id

    def generate(self, conversation: Conversation, num_candidates=1):
        messages = [{"role": msg["role"], "content": msg["content"]} for msg in conversation.get_messages()]

        # DeepSeek and some other models on SiliconFlow don't support n > 1
        # So we need to call the API multiple times sequentially
        responses = []
        for n in range(num_candidates):
            try:
                response = self.client.chat.completions.create(
                    model=self.model_id,
                    n=1,  # Always use n=1 for compatibility
                    messages=messages,
                    temperature=0.7,
                    max_tokens=4096,
                )
                responses.append(response.choices[0].message.content)
            except Exception as e:
                print(f"Error generating candidate {n}: {e}")
                responses.append("")  # Return empty string on error
        
        return responses


class GitHubModels(AbstractLLM):
    """GitHub Models (Azure OpenAI endpoint) - supports gpt-4o-mini"""

    def __init__(self, model_id="gpt-4o-mini", base_url="https://models.inference.ai.azure.com"):
        super().__init__()
        # API key should be loaded from environment variable or config file
        api_key = os.environ.get('GITHUB_MODELS_API_KEY', '')
        if not api_key:
            raise ValueError("GITHUB_MODELS_API_KEY environment variable not set")
        
        self.client = openai.OpenAI(
            api_key=api_key,
            base_url=base_url
        )
        self.model_id = model_id

    def generate(self, conversation: Conversation, num_candidates=1):
        messages = [{"role": msg["role"], "content": msg["content"]} for msg in conversation.get_messages()]

        # gpt-4o-mini supports native parallel generation with n > 1
        response = self.client.chat.completions.create(
            model=self.model_id,
            n=num_candidates,
            messages=messages,
            temperature=0.7,
            max_tokens=4096,
        )

        return [c.message.content for c in response.choices]


class LLMResponse():
    """Class to store the response from the LLM"""
    def __init__(self, iteration, response_num, full_text):
        self.iteration = iteration
        self.response_num = response_num

        self.full_text = full_text
        self.tokens = 0

        self.parsed_text = ""
        self.parsed_length = 0

        self.feedback = ""
        self.compiled = False
        self.rank = -3
        self.message = ""

    def set_parsed_text(self, parsed_text):
        self.parsed_text = parsed_text
        self.parsed_length = len(parsed_text)

    def parse_verilog(self):
        import verilog_handling as vh
        module_list = vh.find_verilog_modules(self.full_text)
        if not module_list:
            print("No modules found in response")
            self.parsed_text = ""
        else:
            for module in module_list:
                self.parsed_text += module + "\n\n"
        self.parsed_length = len(self.parsed_text)

    def calculate_rank(self, outdir, module, testbench):
        filename = os.path.join(outdir,module+".sv")
        vvp_file = os.path.join(outdir,module+".vvp")

        compiler_cmd = f"iverilog -Wall -Winfloop -Wno-timescale -g2012 -s tb -o {vvp_file} {filename} {testbench}"
        simulator_cmd = f"vvp -n {vvp_file}"

        import verilog_handling as vh
        try:
            comp_return,comp_err,comp_out = vh.compile_iverilog(outdir,module,compiler_cmd,self)
        except ValueError as e:
            print(e)
            self.rank = -2
            return

        if comp_return != 0:
            self.feedback = comp_err
            self.compiled = False
            print("Compilation error")
            self.message = "The design failed to compile. Please fix the module. The output of iverilog is as follows:\n"+comp_err

            self.rank = -1

        elif comp_err != "":
            self.feedback = comp_err
            self.compiled = True
            print("Compilation warning")
            self.message = "The design compiled with warnings. Please fix the module. The output of iverilog is as follows:\n"+comp_err

            self.rank = -0.5

        else:
            sim_return,sim_err,sim_out = vh.simulate_iverilog(simulator_cmd)
            mismatch_pattern = r"Mismatches: (\d+) in (\d+) samples"
            match = re.search(mismatch_pattern, sim_out.splitlines()[-1])
            #print(f"Match: {match}")

            if match:
                mismatches = int(match.group(1))
                samples = int(match.group(2))
            else:
                raise ValueError("Simulation output does not contain final mismatch information")

            if mismatches > 0:
                self.feedback = sim_out
                self.compiled = True
                print("Simulation error")
                self.message = "The testbench simulated, but had errors. Please fix the module. The output of iverilog is as follows:\n"+sim_out
            else:
                self.compiled = True
                print("Testbench ran successfully")
                self.message = "The testbench completed successfully"

            print(f"Mismatches: {mismatches}")
            print(f"Samples: {samples}")
            self.rank = (samples-mismatches)/samples

        #return self.rank

