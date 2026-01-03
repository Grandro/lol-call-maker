extends Node

func load_json_data(p_path: String) -> Variant:
	var file: FileAccess = FileAccess.open(p_path, FileAccess.READ)
	var test_json_conv: JSON = JSON.new()
	test_json_conv.parse(file.get_as_text())
	var data: Variant = test_json_conv.get_data()
	
	return data

func write_json_data(p_path: String, p_value: Variant) -> void:
	var file: FileAccess = FileAccess.open(p_path, FileAccess.WRITE)
	file.store_line(JSON.stringify(p_value))

func load_ogg_stream(p_path: String) -> AudioStreamOggVorbis:
	var file: FileAccess = FileAccess.open(p_path, FileAccess.READ)
	var buffer: PackedByteArray = file.get_buffer(file.get_length())
	var stream: AudioStreamOggVorbis = AudioStreamOggVorbis.load_from_buffer(buffer)
	
	return stream

func load_wav_stream(p_path: String) -> AudioStreamWAV:
	var file: FileAccess = FileAccess.open(p_path, FileAccess.READ)
	var buffer: PackedByteArray = file.get_buffer(file.get_length())
	var stream: AudioStreamWAV = AudioStreamWAV.load_from_buffer(buffer)
	
	return stream
