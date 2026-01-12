from datetime import datetime

def log_progress(message):
    """ Fungsi ini mencatat pesan log dengan timestamp dan disimpan ke dalam file log.

    :param message: Pesan log yang akan dicatat
    :return: None
    """

    timestamp_format = '%Y-%h-%d-%H:%M:%S'
    time = datetime.now()
    timestamp = time.strftime(timestamp_format)

    with open('./logs/log_file.txt', 'a') as f:
        f.write(f'{timestamp} : {message}' + '\n')