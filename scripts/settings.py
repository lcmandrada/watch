import sys

from settings_doc import OutputFormat
from settings_doc.main import generate

from src import config

config_module = config
sys.modules["src.config"] = config_module

generate.callback(  # pyright: ignore
    module_path=None,
    class_path=("src.config.Settings",),
    output_format=OutputFormat.DOTENV,
    heading_offset=0,
    update_file=".env.example",
    update_between=(None,),
    templates=None,
)
