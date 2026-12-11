PID=$$
NAME="hi! ${PID}"
echo $NAME
echo $PID

busctl call --user --quiet org.freedesktop.systemd1 /org/freedesktop/systemd1 \
	org.freedesktop.systemd1.Manager StartTransientUnit 'ssa(sv)a(sa(sv))' \
	"foo-foot.scope" fail \
	4 \
		PIDs au 1 "$PID" \
		Requires as 1 "foo.target" \
		Before as 1 "foo.target" \
		PartOf as 1 "foo.target" \
	0

exec foot
