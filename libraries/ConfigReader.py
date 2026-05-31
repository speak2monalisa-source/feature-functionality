import yaml

class ConfigReader:

    def read_config(self, file_path):
        with open(file_path, 'r') as f:
            return yaml.safe_load(f)