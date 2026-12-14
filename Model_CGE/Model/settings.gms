# ======================================================================================================================
# Fælles opsætning for opgaverne
# ======================================================================================================================
# Importeres øverst i alle modelopgaver (opgavesæt 2-4) med: $Import ../settings.gms

# GreenREFORM-funktionerne: @save, @solve, @assert_no_difference, @display_difference m.fl.
# gamY finder stien ud fra opgavefilens mappe (Model/OpgaveX/), ikke ud fra denne fil.
$Import ../../../functions.gms

option cns = conopt;

# Funktionerne i functions.gms summerer over sættet t. Opgavemodellerne er statiske, så t har kun ét år.
set t "År" /2019/;
