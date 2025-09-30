from transformers import BartForConditionalGeneration, BartTokenizer

name = "bart-large-cnn"
model_name = f"facebook/{name}"  # or "facebook/bart-base"
path = f"bart_models/{name}"

tokenizer = BartTokenizer.from_pretrained(model_name)
model = BartForConditionalGeneration.from_pretrained(model_name)

# After loading or training your model
model.save_pretrained(path)
tokenizer.save_pretrained(path)