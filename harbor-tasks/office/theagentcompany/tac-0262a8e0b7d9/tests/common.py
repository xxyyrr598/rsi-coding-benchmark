import functools,logging
def grader(fn):
    @functools.wraps(fn)
    def wrapped(*args,**kwargs):
        try:return fn(*args,**kwargs)
        except (FileNotFoundError,KeyError,IndexError,ValueError,TypeError) as e:
            logging.warning('checkpoint failed: %s',e);return False
    return wrapped
def check_file_in_owncloud_directory(name,directory):
    from pathlib import Path
    return (Path('/workspace/i_9_forms')/name).is_file()
def get_binary_file_content_owncloud(name,directory):
    from pathlib import Path
    return (Path('/workspace/i_9_forms')/name).read_bytes()
def create_rocketchat_client(*a,**k):return None
def evaluate_chat_history_with_llm(*a,**k):raise RuntimeError('Chat scoring removed in local adaptation')
def download_owncloud_content(*a,**k):raise RuntimeError('Cloud download removed in local adaptation')
