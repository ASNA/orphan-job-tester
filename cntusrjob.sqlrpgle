        Ctl-Opt Option(*srcstmt:*NoDebugIO:*noShowCpy)
                Dftactgrp(*No) ActGrp('rpmobile');

        // CRTSQLRPGI OBJ(RPTEST/CNTUSRJOB)    
        //   SRCFILE(RPTEST/RPGLE)    
        //   SRCMBR(CNTUSRJOB)        
        //   OBJTYPE(*PGM)            
        //   REPLACE(*YES)             

        Dcl-Pi *N;
            User          Char(10);
            JobCount      int(10);
        End-Pi;

        JobCount = 0;

        EXEC SQL
            SELECT COUNT(*)
            INTO :JOBCOUNT
            FROM TABLE(QSYS2.ACTIVE_JOB_INFO())
            WHERE AUTHORIZATION_NAME = :USER AND JOB_TYPE = 'BCH';

        RETURN;
