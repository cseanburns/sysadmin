#!/usr/bin/env bash

command clear -x

print_flags() {

	# pride flag
	local red	; red="$(tput setab 196)"
	local orange	; orange="$(tput setab 208)"
	local yellow	; yellow="$(tput setab 226)"
	local green	; green="$(tput setab 46)"
	local blue	; blue="$(tput setab 20)"
	local magenta	; magenta="$(tput setab 129)"
	local pride	; pride=("$red" "$orange" "$yellow" "$green" "$blue" "$magenta") 

	# trans flag
	local lightblue ; lightblue="$(tput setab 39)"
	local pink	; pink="$(tput setab 213)"
	local white	; white="$(tput setab 231)"
	local trans	; trans=("$lightblue" "$pink" "$white" "$pink" "$lightblue")

	local end	; end=$(tput sgr0)

	i=1
	while [ "$i" -ne 0 ] ; do
		printf '%s     ' "${pride[@]}"	; printf '%s\t\t' "${end}" ; sleep 0.5
		printf '%s      ' "${trans[@]}"	; printf '%s\t\t' "${end}" ; sleep 0.5
		((i++))
	done
}

print_flags
