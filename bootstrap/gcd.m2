(* gcd.m2 -- This is a very flourished Modula-2 program to
 * calculate the Greatest Common Divisor, based on Euclides'
 * algorithm.  Used to test the Modula-2 bootstrap compiler.
 *
 * Date      : Mon Feb  7 18:27:11 EET 2022
 * Author    : Luis Colorado <Luis.Colorado.Urcola@gmail.com>
 * Copyright : (C) 2022 Luis Colorado.  All rights reseved.
 * License   : BSD v3
 *
 * Redistribution and use in source and binary forms, with or
 * without modification, are permitted provided that the following
 * conditions are met:
 *
 * 1. Redistributions of source code must retain the above copyright
 *    notice, this list of conditions and the following disclaimer.
 * 2. Redistributions in binary form must reproduce the above
 *    copyright notice, this list of conditions and the following
 *    disclaimer in the documentation and/or other materials
 *    provided with the distribution.
 * 3. The names of the authors may not be used to endorse or promote
 *    products derived from this software without specific prior
 *    written permission.
 *
 * THIS SOFTWARE IS PROVIDED BY THE AUTHOR AND CONTRIBUTORS ``AS
 * IS'' AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
 * LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
 * FOR A PARTICULAR PURPOSE ARE DISCLAIMED.  IN NO EVENT SHALL THE
 * AUTHOR OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
 * INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
 * (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
 * OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
 * INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY,
 * WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING
 * NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF
 * THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 *)
MODULE gcd;
	(* This comment tries to demonstrate 
	 * nested comments
	(* Calculation of the greatest
	 * common divisor of two numbers *)
	 * And the external comment continues here
	 *)

	FROM InOut IMPORT ReadCard, WriteString, WriteLn, WriteCard;

	VAR
		x, y, z: CARDINAL;

		PROCEDURE PromptCardinal( (* Displays a prompt and inputs a
								   * value for a CARDINAL variable *)
				Prompt: ARRAY OF CHAR; (* Prompt string *)
				VAR TheVar: CARDINAL); (* Variable to be input *)
		BEGIN
			WriteString(Prompt); ReadCard(TheVar); WriteLn
		END PromptCardinal;

		PROCEDURE ApplyGDCOnce( (* computes one step of GDC *)
				x, y: CARDINAL);
			VAR z: CARDINAL;
		BEGIN
			z := x MOD y; x := y; y := z
		END ApplyCDCOnce; 

BEGIN
	PromptCardinal("x: ", x);
	PromptCardinal("y: ", y);

    WHILE y # 0 DO
		ApplyGDCOnce(x, y)
    END;

    WriteString('mcd = ');
	WriteCard(x, 6);
	WriteLn
END gcd.
