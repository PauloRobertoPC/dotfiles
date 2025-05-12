from ulauncher.api.client.Extension import Extension
from ulauncher.api.client.EventListener import EventListener
from ulauncher.api.shared.event import KeywordQueryEvent, ItemEnterEvent
from ulauncher.api.shared.item.ExtensionSmallResultItem import ExtensionSmallResultItem
from ulauncher.api.shared.action.ExtensionCustomAction import ExtensionCustomAction
from ulauncher.api.shared.action.RenderResultListAction import RenderResultListAction
from ulauncher.api.shared.action.HideWindowAction import HideWindowAction

import subprocess

def get_cliphist_list(pattern:str):
    # result = subprocess.run(["cliphist", "list", "|", "fzf", f'--filter="{pattern}"'], capture_output=True, text=True, shell=True)
    result = subprocess.run(f'cliphist list | fzf --filter="{pattern}"', capture_output=True, text=True, shell=True)
    clipboard = []
    if result.returncode == 0:
        cliphist = result.stdout.splitlines()
        clipboard = list(map(lambda x: tuple(x.split("\t", maxsplit=1)), cliphist))
    return clipboard

def get_cliphist_text(number:str):
    result = subprocess.run(f"cliphist decode {number}".split(), capture_output=True, text=True)
    text = ""
    if result.returncode == 0:
        text = result.stdout
    return text

def copy_to_clipboard(text: str):
    try:
        # Use wl-copy with the --primary flag
        process = subprocess.run(
            ["wl-copy"],
            input=text,
            text=True,
            check=True  # Ensure the process raises an exception if it fails
        )
        print("Text copied to primary clipboard.")
    except FileNotFoundError:
        print("Error: wl-copy is not installed or not in PATH.")
    except subprocess.CalledProcessError as e:
        print(f"Error: Failed to copy to clipboard: {e}")

def has_subsequence(text, pattern):
    it = iter(text)
    return all(char in it for char in pattern)

class ClipboardCliphist(Extension):
    def __init__(self):
        super().__init__()
        self.subscribe(KeywordQueryEvent, KeywordQueryEventListener())
        self.subscribe(ItemEnterEvent, ItemEnterEventListener())
        
class KeywordQueryEventListener(EventListener):
    def on_event(self, event, extension):
        query = event.get_argument() or ""
        clipboard = get_cliphist_list(query)
        tot = min(len(clipboard), 20)
        items = list(map(lambda x: 
                         ExtensionSmallResultItem(
                             icon="images/icon.png",
                             name = x[1],
                             on_enter=ExtensionCustomAction(x[0], keep_app_open=False))
                         , clipboard[:tot]))
        return RenderResultListAction(items)
    
class ItemEnterEventListener(EventListener):
    def on_event(self, event, extension):
        copy_to_clipboard(get_cliphist_text(event.get_data()))

if __name__ == '__main__':
    ClipboardCliphist().run()
