#!/bin/bash

main='/etc/asterisk/'

sip=$main'sip.conf'
ext=$main'extensions.conf'
vcm=$main'voicemail.conf'

bkp=$main'backups/'
mkdir -p $bkp

now=`date +%Y-%m-%d--%Hh:%Mmin`

cp $sip $bkp$now'_sip'
cp $ext $bkp$now'_ext'
cp $vcm $bkp$now'_vcm'


if [ $# -eq 3 ] &&
	echo $1 | grep -q '^[0-9]\+$' &&
	echo $2 | grep -q '^[0-9]\+$'
then
	fim=$(($1+$2-1))
	for num_user in $(seq $1 $fim)
	do

		if grep -qFx '['$num_user']' $sip
		then
			echo '[AVISO] O user' $num_user 'já existe no sip'
		else
			{
			echo
			echo '['$num_user']'
			echo 'type=friend'
			echo 'host=dynamic'
			echo 'secret='$3
			echo 'context=internal'
			} >> $sip
		fi

		if grep -q '=> '$num_user',' $ext
		then
			echo '[AVISO] O user' $num_user 'já existe nas extensions'
		else
			{
			echo
			echo 'exten => '$num_user',1,Answer()'
			echo 'exten => '$num_user',2,Dial(SIP/'$num_user',60)'
			echo 'exten => '$num_user',3,Playback(vm-nobodyavail)'
			echo 'exten => '$num_user',4,VoiceMail('$num_user'@main)'
			echo 'exten => '$num_user',5,Hangup()'
			} >> $ext
		fi

		if grep -qx $num_user' => '$num_user $vcm
		then
			echo '[AVISO] O user' $num_user 'já existe no voicemail'
		else
			echo $num_user' => '$num_user >> $vcm
		fi

	done
else
	echo '[ERRO] Tem de ter 3 argumentos e os dois primeiros têm de ser inteiros positivos. Relembrando que a ordem é: num_inicial quantidade_users senha_users'
fi	
