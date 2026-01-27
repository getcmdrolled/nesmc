$data modify storage nes:cpu opmode set from storage nes:cpu op2mode[$(op)]
$data modify storage nes:cpu opfunc set from storage nes:cpu op2func[$(op)]
$execute store result score !cpu_op_bytes math run data get storage nes:cpu op2bytes[$(op)]