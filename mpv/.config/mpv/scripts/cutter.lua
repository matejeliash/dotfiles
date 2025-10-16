local utils = require("mp.utils")
local mp = require("mp")
local msg = require("mp.msg")
local opt = require("mp.options")

local output_filename = nil
local start_time = nil
local end_time = nil

function check_times()
	if not start_time or not end_time then
		mp.osd_message("Error: start_time or end_time is not set")
		return false
	end

	if tonumber(end_time) <= tonumber(start_time) then
		mp.osd_message(
			"Error: end_time is smaller than start_time: " .. tostring(start_time) .. ">= " .. tostring(end_time)
		)
		return false
	end

	return true
end

function set_start_time()
	start_time = mp.get_property_number("time-pos")
	mp.osd_message("start_time set to: " .. tostring(start_time))
end

function set_end_time()
	end_time = mp.get_property_number("time-pos")
	check_times()
	mp.osd_message("end_time set to: " .. tostring(end_time))
end

function test()
	mp.osd_message("positions: " .. tostring(start_time) .. " " .. tostring(end_time))
end

function cut()
	if check_times() == false then
		return
	end

	local filename = mp.get_property("filename")
	local path = mp.get_property("path")

	local videos_dir = os.getenv("HOME") .. "/Videos/"
	output_filename = videos_dir .. "CUT-" .. filename
	local args = {
		"ffmpeg",
		"-y",
		"-i",
		path,
		"-map",
		"0",
		"-ss",
		tostring(start_time),
		"-to",
		tostring(end_time), -- fixed here
		"-c",
		"copy",
		output_filename,
	}

	-- for i, v in ipairs(args) do
	--     print(i, v)
	-- end

	mp.osd_message("Cutting started, it may take a long time !!!")

	local r = mp.command_native({
		name = "subprocess",
		playback_only = false,
		capture_stdout = true,
		detach = false,
		args = args,
	})

	if r.status == 0 then
		mp.osd_message("File: " .. output_filename .. " was created !!!")
	else
		mp.osd_message("Ffmpeg error :" .. r.status)
	end
end

mp.add_key_binding("F1", "set_start_time", set_start_time)
mp.add_key_binding("F2", "set_end_time", set_end_time)
mp.add_key_binding("F3", "cut", cut)
