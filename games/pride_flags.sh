#!/usr/bin/env bash

command clear -x

draw() {
	local height	; height="$(tput lines)"
	local width	; width="$(tput cols)"
	local display_h	; display_h="$(( height / 2))"
	local display_w ; display_w="$(( width / 2 - 40))"
	tput cup $display_h $display_w
}

print_flags() {
	# pride flag
	local red	; red="$(tput setab 196)"
	local orange	; orange="$(tput setab 208)"
	local yellow	; yellow="$(tput setab 226)"
	local green	; green="$(tput setab 46)"
	local blue	; blue="$(tput setab 20)"
	local magenta	; magenta="$(tput setab 129)"
	local pride	; pride=("$red" "$orange" "$yellow" "$green" "$blue" "$magenta") 

	# demi flag
	local black	; black="$(tput setab 0)"
	local white	; white="$(tput setab 231)"
	local purple	; purple="$(tput setab 90)"
	local gray	; gray="$(tput setab 251)"
	local demi	; demi=("$black" "$white" "$purple" "$gray")
	 
	# trans flag
	local lightblue ; lightblue="$(tput setab 39)"
	local pink	; pink="$(tput setab 213)"
	local white	; white="$(tput setab 231)"
	local trans	; trans=("$lightblue" "$pink" "$white" "$pink" "$lightblue")

	local end	; end=$(tput sgr0)

	i=1
	while [ "$i" -ne 0 ] ; do
		command clear -x ; draw
		tput civis	# make cursor invisible
		printf '%s     ' "${pride[@]}"	; printf '%s\t' "${end}" ; sleep 0.5
		printf '%s     ' "${demi[@]}"	; printf '%s\t' "${end}" ; sleep 0.5
		printf '%s     ' "${trans[@]}"	; printf '%s\n' "${end}" ; sleep 0.5
		((i++))
	done
}

quit() {
	tput cnorm	# restore cursor
	command clear -x
	exit 0
}

trap quit 1 2 3 6 EXIT

print_flags
