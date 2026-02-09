/*
	whatbin.c - filters binary (nonprint) characters from stdin
	Author Jacob A. Psimos
*/

#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>

int main(int argc, char* argv[])
{
	int in;
	
	while((in = getchar()) != EOF)
	{
		if(!isprint(in))
		{
			putchar(in);
		}
	}
	
	return 0;
}