#ffox 147 liittyvät? vieläkö tarttee säätää?
#ffox 147? https://www.phoronix.com/news/Firefox-147-XDG-Base-Directory liittyy?

function oldprof() {
	dqb "olfprof ${1} ${2}"

	[ -z "${1}" ] && exit 99
	dqb "pars ok"
	local tmp=$(grep ${1} /etc/passwd | wc -l) #ÄLÄ PERKELEEN TONTTU KÄYTÄ "grep -c" MISSÄÄN	

	if [ ${tmp} -gt 0 ] ; then 
		if [ -d ${1}/.mozilla ] ; then
			${NKVD} ${1}/.mozilla/*
			${smr} -rf ${1}/.mozilla 
		fi
	
		${odio} mkdir -p ${1}/.mozilla/firefox
	fi

	if [ ${debug} -eq 1 ] ; then
		echo "AFTER MKDIR" #;sleep 3
		ls -las ${1}/.mozilla/firefox #;sleep 3
		echo "eEXIT oldprof($1)"
	fi

	dqb "olfprof ${1} ${2} DONE"
	csleep 3
}

function createnew() {
	dqb "createnwet ${1} , ${2}"
	[ -z "${1}" ] && exit 99

	dqb "pars ok"
	csleep 1

	local tmp=$(grep ${1} /etc/passwd | wc -l)
	#TODO:fox glob. mjaksi jatkossa?
	local fox=$(${odio} which firefox)

	if [ ${tmp} -gt 0 ] ; then 
		if [ -x ${fox} ] ; then
			${fox}&
	
			if [ $? -eq 0 ] ; then
				sleep 3 #trpeellinen viive?
				${whack} firefox-esr 
				${whack} firefox
			else
				echo "COULD NOT START FOX"
			fi
		else
			echo "https://www.youtube.com/watch?v=PjotFePip2M" 
		fi
	else
		echo "NO SUCH AGENCY"
	fi

	csleep 3 #tartteeko tämän?
	dqb "createnwet ${1} , ${2} DONE"
}

function findprof() {
	dqb "FINDPROF ( ${1} , ${2} ("
#TODO:tähän kohtaan muutoksia, uudemmalla ffoxilla prof pitäisi etsiä toisin
	result=$(find ${1} -type d  | grep -v '+' | grep ${2}  | head -n 1 )
}

function copy_to() {
	#TODO:hissiinkin testaus uusiksi ASAP löytynene typon takia
	dqb "copy_to ${1} ; ${2} ; ${3}"
	csleep 1
	
	[ -z "${1}" ] && exit 99
	[ -d ${2} ] || exit 68
	[ -z "${3}" ] && exit 69
	[ -d ${3} ] || exit 70

	dqb "pars.ok"
	csleep 1

	local tget
	findprof ${2} ${1}
	tget=${result}
	[ -z "${tget}" ] && dqb "TGET SHOULD NOT BE EMPTY!!!"

	dqb "IN 2 SECONDS:mv , src= ${3}/ \*.js tgt= ${tget}"
	csleep 2

	local f
	for f in $(find ${3} -type f -name "*.js*" ) ; do mv ${f} ${tget} ; done		
	
	if [ ${debug} -eq 1 ] ; then
		echo "AFT3R MV" #;sleep 2
		ls -las ${tget}
		sleep 2
	fi	

	csleep 1
	dqb "copy_to D0N3"
}

function access() {
	dqb "access ${1} , ${2}"
	[ -z "${1}" ] && exit 99
	[ -z "${2}" ] && exit 98
	dqb "shdgfsdhgfsdhgf"

	#HUOM.pitäöisiköhän grepata /e/paswd ennenq sco?
	if [ -d ${2}/.mozilla ] ; then 
		${sco} -R ${1}:${1} ${2}/.mozilla
		${scm} -R 0700 ${2}/.mozilla 	
	fi

	[ -d ${2}/Downloads ] || ${odio} mkdir ${2}/Downloads

	${sco} -R ${1}:${1} ${2}/Downloads
	${scm} u+wx ${2}/Downloads
	${scm} o+w /tmp 

	dqb "access d0n3"
}

function imp_prof() {
	dqb "imp_prof ${1} ${2} ${3}"
	csleep 1

	#riittäisikö tämmöiset t rk? toivottavasti
	[ -z "${1}" ] && exit 99
	[ -z "${2}" ] && exit 98
	[ -z "${3}" ] && exit 97
	[ -d /home/${2} ] || exit 96

	dqb "pars_ok"
	csleep 1
	#TODO:$2 kanssa se greppaus-tarkistus jo tässä?
	${scm} 0700 /home/${2}

	oldprof /home/${2}
	${sco} -R ${2}:${2} /home/${2}/.mozilla/firefox
	createnew ${2}
	copy_to ${1} /home/${2}/.mozilla/firefox ${3}
	access ${2} /home/${2}

	dqb "imp_prof done dnoe"
}

function exp_prof() {
	dqb "exp_pros ${1} ${2}"

	#riittäisikö tämmöiset trk?
	[ -z "${1}" ] && exit 99
	[ -z "${2}" ] && exit 98

	dqb "oars_ok"
	local tget
	local oldd
	local f
	
	findprof ~/.mozilla/firefox ${2}
	tget=${result}
	dqb "TG3T=${tget}"
	oldd=$(pwd)

	cd ${tget}

#	#240626:rnd-kikkailu edelleen peellinen?
#	${odio} touch ./rnd
#	${sco} ${n}:${n} ./rnd
#	${scm} 0644 ./rnd
#	dd if=/dev/random bs=6 count=1 > ./rnd
#
#	${srat} -cvf ${1} ./rnd
	for f in $(find . -name "*.js" ) ; do ${srat} -rf ${1} ${f} ; done

	cd ${oldd}
	dqb "eprof.D03N"
}
