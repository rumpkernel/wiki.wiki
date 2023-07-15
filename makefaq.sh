#!/bin/sh

INPUT=FAQ.in

# awk needs to be gawk compatible
: ${AWK:=gawk}

${AWK} '
BEGIN {
	QUESTION=1
	ANSWER=2
	nameprefix = "user-content-"
}

function err(msg) {
	print "ERROR:", msg | "cat 1>&2"
	error = 1
	exit
}

/_Q_/ && NF == 1 {
	if (state == QUESTION) {
		err("missing _A_ before line " FNR);
	}
	state = QUESTION
	curq = numq++
	space = ""
	next
}

/_A_/ && NF == 1 {
	if (state != QUESTION) {
		err("missing _Q_ before line " FNR);
	}
	state = ANSWER
	space = ""
	next
}

{
	if (state == QUESTION) {
		q[curq] = q[curq] space $O
		space = " "
	} else if (state == ANSWER) {
		a[curq] = a[curq] space $0
		space = "\n"
	} else {
		intro = intro space $0
		space = "\n"
	}
}

END {
	if (error)
		exit error

	if (state != ANSWER) {
		err("unexpected end of file")
	}

	print "<!--"
	print "	NOTE: AUTOMATICALLY GENERATED, DO NOT EDIT!"
	print "	CHANGES WILL BE LOST!"
	print "	Edit \"'${INPUT}'\" and run \"'$0'\""
	print "-->"

	print ""
	print intro
	print ""
	print "# Questions (with links to answers)"
	print ""

	for (i = 0; i <= curq; i++) {
		qtag[i] = q[i]
		sub("\\?$", "", qtag[i])
		gsub("[^A-Za-z0-9]", "_", qtag[i])
		printf("* [%s](#%s%s)\n", q[i], nameprefix, qtag[i]);
	}

	print ""
	print "# Questions and Answers"

	for (i = 0; i <= curq; i++) {
		printf("\n");
		printf("<a name=%s%s></a>\n### %s\n", \
		    nameprefix, qtag[i], q[i]);
		printf("\n%s\n", a[i]);
	}
}' < ${INPUT} > Info:-FAQ.md
