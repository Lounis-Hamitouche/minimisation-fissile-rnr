
% Increase counter:

if (exist('idx', 'var'));
  idx = idx + 1;
else;
  idx = 1;
end;

% Version, title and date:

VERSION                   (idx, [1: 14])  = 'Serpent 2.1.29' ;
COMPILE_DATE              (idx, [1: 20])  = 'Sep  2 2024 09:33:22' ;
DEBUG                     (idx, 1)        = 0 ;
TITLE                     (idx, [1:  8])  = 'Untitled' ;
CONFIDENTIAL_DATA         (idx, 1)        = 0 ;
INPUT_FILE_NAME           (idx, [1: 72])  = '/home/user/Hamitouche/minimisation-fissile-rnr/output/01_code_lounis.inp' ;
WORKING_DIRECTORY         (idx, [1: 53])  = '/home/user/Hamitouche/minimisation-fissile-rnr/output' ;
HOSTNAME                  (idx, [1: 12])  = 'SYS-Ubuntu22' ;
CPU_TYPE                  (idx, [1: 28])  = 'QEMU Virtual CPU version 2.5' ;
CPU_MHZ                   (idx, 1)        = 1.0 ;
START_DATE                (idx, [1: 24])  = 'Sun Dec 13 14:54:10 2026' ;
COMPLETE_DATE             (idx, [1: 24])  = 'Sun Dec 13 14:54:50 2026' ;

% Run parameters:

POP                       (idx, 1)        = 10000 ;
CYCLES                    (idx, 1)        = 20 ;
SKIP                      (idx, 1)        = 10 ;
BATCH_INTERVAL            (idx, 1)        = 1 ;
SRC_NORM_MODE             (idx, 1)        = 2 ;
SEED                      (idx, 1)        = 1797170050 ;
UFS_MODE                  (idx, 1)        = 0 ;
UFS_ORDER                 (idx, 1)        = 1.00000;
NEUTRON_TRANSPORT_MODE    (idx, 1)        = 1 ;
PHOTON_TRANSPORT_MODE     (idx, 1)        = 0 ;
GROUP_CONSTANT_GENERATION (idx, 1)        = 1 ;
B1_CALCULATION            (idx, [1:  3])  = [ 0 0 0 ];
B1_BURNUP_CORRECTION      (idx, 1)        = 0 ;
IMPLICIT_REACTION_RATES   (idx, 1)        = 1 ;

% Optimization:

OPTIMIZATION_MODE         (idx, 1)        = 4 ;
RECONSTRUCT_MICROXS       (idx, 1)        = 1 ;
RECONSTRUCT_MACROXS       (idx, 1)        = 1 ;
MG_MAJORANT_MODE          (idx, 1)        = 0 ;

% Parallelization:

MPI_TASKS                 (idx, 1)        = 1 ;
OMP_THREADS               (idx, 1)        = 1 ;
MPI_REPRODUCIBILITY       (idx, 1)        = 0 ;
OMP_REPRODUCIBILITY       (idx, 1)        = 1 ;
SHARE_BUF_ARRAY           (idx, 1)        = 1 ;
SHARE_RES2_ARRAY          (idx, 1)        = 1 ;

% File paths:

XS_DATA_FILE_PATH         (idx, [1: 45])  = '/home/PROGS/SERPENT/xsdata/sss_endfb7u.xsdata' ;
DECAY_DATA_FILE_PATH      (idx, [1:  3])  = 'N/A' ;
SFY_DATA_FILE_PATH        (idx, [1:  3])  = 'N/A' ;
NFY_DATA_FILE_PATH        (idx, [1:  3])  = 'N/A' ;
BRA_DATA_FILE_PATH        (idx, [1:  3])  = 'N/A' ;

% Collision and reaction sampling (neutrons/photons):

MIN_MACROXS               (idx, [1:   4]) = [  5.00000E-02 2.7E-09  0.00000E+00 0.0E+00 ];
DT_THRESH                 (idx, [1:  2])  = [  9.00000E-01  9.00000E-01 ];
ST_FRAC                   (idx, [1:   4]) = [  2.23147E-03 0.01356  0.00000E+00 0.0E+00 ];
DT_FRAC                   (idx, [1:   4]) = [  9.97769E-01 3.0E-05  0.00000E+00 0.0E+00 ];
DT_EFF                    (idx, [1:   4]) = [  6.51715E-01 0.00099  0.00000E+00 0.0E+00 ];
REA_SAMPLING_EFF          (idx, [1:   4]) = [  1.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
REA_SAMPLING_FAIL         (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
TOT_COL_EFF               (idx, [1:   4]) = [  6.52464E-01 0.00098  0.00000E+00 0.0E+00 ];
AVG_TRACKING_LOOPS        (idx, [1:   8]) = [  2.47550E+00 0.00126  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
AVG_TRACKS                (idx, [1:   4]) = [  6.39744E+01 0.00331  0.00000E+00 0.0E+00 ];
AVG_REAL_COL              (idx, [1:   4]) = [  6.39582E+01 0.00331  0.00000E+00 0.0E+00 ];
AVG_VIRT_COL              (idx, [1:   4]) = [  3.40698E+01 0.00459  0.00000E+00 0.0E+00 ];
AVG_SURF_CROSS            (idx, [1:   4]) = [  2.39521E-02 0.01834  0.00000E+00 0.0E+00 ];
LOST_PARTICLES            (idx, 1)        = 0 ;

% Run statistics:

CYCLE_IDX                 (idx, 1)        = 20 ;
SOURCE_POPULATION         (idx, 1)        = 199936 ;
MEAN_POP_SIZE             (idx, [1:  2])  = [  9.99680E+03 0.00422 ];
MEAN_POP_WGT              (idx, [1:  2])  = [  9.99680E+03 0.00422 ];
SIMULATION_COMPLETED      (idx, 1)        = 1 ;

% Running times:

TOT_CPU_TIME              (idx, 1)        =  6.50369E-01 ;
RUNNING_TIME              (idx, 1)        =  6.63117E-01 ;
INIT_TIME                 (idx, [1:  2])  = [  5.22167E-02  5.22167E-02 ];
PROCESS_TIME              (idx, [1:  2])  = [  5.35000E-03  5.35000E-03 ];
TRANSPORT_CYCLE_TIME      (idx, [1:  3])  = [  6.05500E-01  6.05500E-01  0.00000E+00 ];
MPI_OVERHEAD_TIME         (idx, [1:  2])  = [  0.00000E+00  0.00000E+00 ];
ESTIMATED_RUNNING_TIME    (idx, [1:  2])  = [  6.63083E-01  0.00000E+00 ];
CPU_USAGE                 (idx, 1)        = 0.98078 ;
TRANSPORT_CPU_USAGE       (idx, [1:   2]) = [  9.98803E-01 9.5E-05 ];
OMP_PARALLEL_FRAC         (idx, 1)        =  9.17963E-01 ;

% Memory usage:

AVAIL_MEM                 (idx, 1)        = 7937.36 ;
ALLOC_MEMSIZE             (idx, 1)        = 482.90;
MEMSIZE                   (idx, 1)        = 446.40;
XS_MEMSIZE                (idx, 1)        = 239.57;
MAT_MEMSIZE               (idx, 1)        = 141.13;
RES_MEMSIZE               (idx, 1)        = 0.71;
MISC_MEMSIZE              (idx, 1)        = 65.00;
UNKNOWN_MEMSIZE           (idx, 1)        = 0.00;
UNUSED_MEMSIZE            (idx, 1)        = 36.50;

% Geometry parameters:

TOT_CELLS                 (idx, 1)        = 14 ;
UNION_CELLS               (idx, 1)        = 0 ;

% Neutron energy grid:

NEUTRON_ERG_TOL           (idx, 1)        =  0.00000E+00 ;
NEUTRON_ERG_NE            (idx, 1)        = 203014 ;
NEUTRON_EMIN              (idx, 1)        =  1.00000E-11 ;
NEUTRON_EMAX              (idx, 1)        =  2.00000E+01 ;

% Unresolved resonance probability table sampling:

URES_DILU_CUT             (idx, 1)        =  1.00000E-09 ;
URES_EMIN                 (idx, 1)        =  1.00000E+37 ;
URES_EMAX                 (idx, 1)        = -1.00000E+37 ;
URES_AVAIL                (idx, 1)        = 14 ;
URES_USED                 (idx, 1)        = 0 ;

% Nuclides and reaction channels:

TOT_NUCLIDES              (idx, 1)        = 21 ;
TOT_TRANSPORT_NUCLIDES    (idx, 1)        = 21 ;
TOT_DOSIMETRY_NUCLIDES    (idx, 1)        = 0 ;
TOT_DECAY_NUCLIDES        (idx, 1)        = 0 ;
TOT_PHOTON_NUCLIDES       (idx, 1)        = 0 ;
TOT_REA_CHANNELS          (idx, 1)        = 719 ;
TOT_TRANSMU_REA           (idx, 1)        = 0 ;

% Neutron physics options:

USE_DELNU                 (idx, 1)        = 1 ;
USE_URES                  (idx, 1)        = 0 ;
USE_DBRC                  (idx, 1)        = 0 ;
IMPL_CAPT                 (idx, 1)        = 0 ;
IMPL_NXN                  (idx, 1)        = 1 ;
IMPL_FISS                 (idx, 1)        = 0 ;
DOPPLER_PREPROCESSOR      (idx, 1)        = 0 ;
TMS_MODE                  (idx, 1)        = 0 ;
SAMPLE_FISS               (idx, 1)        = 1 ;
SAMPLE_CAPT               (idx, 1)        = 1 ;
SAMPLE_SCATT              (idx, 1)        = 1 ;

% Radioactivity data:

TOT_ACTIVITY              (idx, 1)        =  0.00000E+00 ;
TOT_DECAY_HEAT            (idx, 1)        =  0.00000E+00 ;
TOT_SF_RATE               (idx, 1)        =  0.00000E+00 ;
ACTINIDE_ACTIVITY         (idx, 1)        =  0.00000E+00 ;
ACTINIDE_DECAY_HEAT       (idx, 1)        =  0.00000E+00 ;
FISSION_PRODUCT_ACTIVITY  (idx, 1)        =  0.00000E+00 ;
FISSION_PRODUCT_DECAY_HEAT(idx, 1)        =  0.00000E+00 ;
INHALATION_TOXICITY       (idx, 1)        =  0.00000E+00 ;
INGESTION_TOXICITY        (idx, 1)        =  0.00000E+00 ;
ACTINIDE_INH_TOX          (idx, 1)        =  0.00000E+00 ;
ACTINIDE_ING_TOX          (idx, 1)        =  0.00000E+00 ;
FISSION_PRODUCT_INH_TOX   (idx, 1)        =  0.00000E+00 ;
FISSION_PRODUCT_ING_TOX   (idx, 1)        =  0.00000E+00 ;
SR90_ACTIVITY             (idx, 1)        =  0.00000E+00 ;
TE132_ACTIVITY            (idx, 1)        =  0.00000E+00 ;
I131_ACTIVITY             (idx, 1)        =  0.00000E+00 ;
I132_ACTIVITY             (idx, 1)        =  0.00000E+00 ;
CS134_ACTIVITY            (idx, 1)        =  0.00000E+00 ;
CS137_ACTIVITY            (idx, 1)        =  0.00000E+00 ;
PHOTON_DECAY_SOURCE       (idx, 1)        =  0.00000E+00 ;
NEUTRON_DECAY_SOURCE      (idx, 1)        =  0.00000E+00 ;
ALPHA_DECAY_SOURCE        (idx, 1)        =  0.00000E+00 ;
BETA_DECAY_SOURCE         (idx, 1)        =  0.00000E+00 ;

% Normaliation coefficient:

NORM_COEF                 (idx, [1:   4]) = [  9.97069E-05 0.00337  0.00000E+00 0.0E+00 ];

% Analog reaction rate estimators:

CONVERSION_RATIO          (idx, [1:   2]) = [  1.12830E+00 0.00486 ];
U235_FISS                 (idx, [1:   4]) = [  3.74995E-03 0.04812  1.03047E-02 0.04918 ];
U238_FISS                 (idx, [1:   4]) = [  5.15923E-02 0.01044  1.41665E-01 0.00873 ];
PU239_FISS                (idx, [1:   4]) = [  2.32384E-01 0.00566  6.38139E-01 0.00268 ];
PU240_FISS                (idx, [1:   4]) = [  2.53862E-02 0.01670  6.97230E-02 0.01643 ];
PU241_FISS                (idx, [1:   4]) = [  3.71060E-02 0.01183  1.01894E-01 0.01065 ];
U235_CAPT                 (idx, [1:   4]) = [  1.19061E-03 0.04165  1.92504E-03 0.04212 ];
U238_CAPT                 (idx, [1:   4]) = [  3.50496E-01 0.00416  5.66419E-01 0.00210 ];
PU239_CAPT                (idx, [1:   4]) = [  6.80329E-02 0.00895  1.09923E-01 0.00679 ];
PU240_CAPT                (idx, [1:   4]) = [  3.80162E-02 0.01338  6.14356E-02 0.01286 ];
PU241_CAPT                (idx, [1:   4]) = [  6.48161E-03 0.03591  1.04680E-02 0.03491 ];

% Neutron balance (particles/weight):

BALA_SRC_NEUTRON_SRC        (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_SRC_NEUTRON_FISS       (idx, [1:  2])  = [ 199936 2.00000E+05 ];
BALA_SRC_NEUTRON_NXN        (idx, [1:  2])  = [ 0 4.18913E+02 ];
BALA_SRC_NEUTRON_VR         (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_SRC_NEUTRON_TOT        (idx, [1:  2])  = [ 199936 2.00419E+05 ];

BALA_LOSS_NEUTRON_CAPT       (idx, [1:  2])  = [ 123793 1.24124E+05 ];
BALA_LOSS_NEUTRON_FISS       (idx, [1:  2])  = [ 72894 7.30422E+04 ];
BALA_LOSS_NEUTRON_LEAK       (idx, [1:  2])  = [ 3249 3.25235E+03 ];
BALA_LOSS_NEUTRON_CUT        (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_LOSS_NEUTRON_TOT        (idx, [1:  2])  = [ 199936 2.00419E+05 ];

BALA_NEUTRON_DIFF            (idx, [1:  2])  = [ 0 2.91038E-11 ];

% Normalized total reaction rates (neutrons):

TOT_POWER                 (idx, [1:   2]) = [  1.21770E-11 0.00176 ];
TOT_POWDENS               (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_GENRATE               (idx, [1:   2]) = [  1.06813E+00 0.00177 ];
TOT_FISSRATE              (idx, [1:   2]) = [  3.65217E-01 0.00176 ];
TOT_CAPTRATE              (idx, [1:   2]) = [  6.18576E-01 0.00097 ];
TOT_ABSRATE               (idx, [1:   2]) = [  9.83793E-01 0.00033 ];
TOT_SRCRATE               (idx, [1:   2]) = [  9.97069E-01 0.00337 ];
TOT_FLUX                  (idx, [1:   2]) = [  2.17803E+02 0.00254 ];
TOT_PHOTON_PRODRATE       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
TOT_LEAKRATE              (idx, [1:   2]) = [  1.62074E-02 0.02022 ];
ALBEDO_LEAKRATE           (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_LOSSRATE              (idx, [1:   2]) = [  1.00000E+00 0.0E+00 ];
TOT_CUTRATE               (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_RR                    (idx, [1:   2]) = [  6.38926E+01 0.00236 ];
INI_FMASS                 (idx, 1)        =  0.00000E+00 ;
TOT_FMASS                 (idx, 1)        =  0.00000E+00 ;

% Fission neutron and energy production:

NUBAR                     (idx, [1:   2]) = [  2.92464E+00 6.2E-05 ];
FISSE                     (idx, [1:   2]) = [  2.08104E+02 3.0E-06 ];

% Criticality eigenvalues:

ANA_KEFF                  (idx, [1:   6]) = [  1.06634E+00 0.00328  1.06389E+00 0.00298  3.75462E-03 0.04878 ];
IMP_KEFF                  (idx, [1:   2]) = [  1.07053E+00 0.00177 ];
COL_KEFF                  (idx, [1:   2]) = [  1.07141E+00 0.00248 ];
ABS_KEFF                  (idx, [1:   2]) = [  1.07053E+00 0.00177 ];
ABS_KINF                  (idx, [1:   2]) = [  1.08820E+00 0.00167 ];
GEOM_ALBEDO               (idx, [1:   6]) = [  1.00000E+00 0.0E+00  1.00000E+00 0.0E+00  1.00000E+00 0.0E+00 ];

% ALF (Average lethargy of neutrons causing fission):
% Based on E0 = 2.000000E+01 MeV

ANA_ALF                   (idx, [1:   2]) = [  5.03268E+00 0.00184 ];
IMP_ALF                   (idx, [1:   2]) = [  5.04363E+00 0.00157 ];

% EALF (Energy corresponding to average lethargy of neutrons causing fission):

ANA_EALF                  (idx, [1:   2]) = [  1.30532E-01 0.00920 ];
IMP_EALF                  (idx, [1:   2]) = [  1.29083E-01 0.00801 ];

% AFGE (Average energy of neutrons causing fission):

ANA_AFGE                  (idx, [1:   2]) = [  8.38940E-01 0.00586 ];
IMP_AFGE                  (idx, [1:   2]) = [  8.40862E-01 0.00315 ];

% Forward-weighted delayed neutron parameters:

FWD_ANA_BETA_ZERO         (idx, [1:  14]) = [  4.09681E-03 0.01691  9.29713E-05 0.20559  6.89471E-04 0.07379  6.45255E-04 0.05596  1.70512E-03 0.04104  7.39421E-04 0.07506  2.24576E-04 0.10819 ];
FWD_ANA_LAMBDA            (idx, [1:  14]) = [  8.34998E-01 0.05776  8.35997E-03 0.16863  3.01255E-02 0.00080  1.12699E-01 0.00372  3.29304E-01 0.00235  1.25448E+00 0.00993  7.80404E+00 0.07470 ];

% Beta-eff using Meulekamp's method:

ADJ_MEULEKAMP_BETA_EFF    (idx, [1:  14]) = [  3.60878E-03 0.02449  8.43444E-05 0.28466  6.34406E-04 0.11407  5.39316E-04 0.10581  1.51670E-03 0.06640  6.57384E-04 0.12974  1.76628E-04 0.16599 ];
ADJ_MEULEKAMP_LAMBDA      (idx, [1:  14]) = [  7.97229E-01 0.08507  1.28495E-02 0.01016  3.00719E-02 0.00061  1.12895E-01 0.00384  3.29856E-01 0.00271  1.26502E+00 0.01223  7.98276E+00 0.07154 ];

% Adjoint weighted time constants using Nauchi's method:

ADJ_NAUCHI_GEN_TIME       (idx, [1:   6]) = [  4.30349E-07 0.01725  4.29228E-07 0.01712  6.95444E-07 0.17252 ];
ADJ_NAUCHI_LIFETIME       (idx, [1:   6]) = [  4.58625E-07 0.01555  4.57440E-07 0.01547  7.39551E-07 0.17038 ];
ADJ_NAUCHI_BETA_EFF       (idx, [1:  14]) = [  3.48065E-03 0.05130  1.05814E-04 0.33570  5.89470E-04 0.15837  5.64732E-04 0.12628  1.43325E-03 0.05391  5.72932E-04 0.15082  2.14460E-04 0.20619 ];
ADJ_NAUCHI_LAMBDA         (idx, [1:  14]) = [  8.87636E-01 0.13649  1.27649E-02 0.01433  3.01457E-02 0.00116  1.12575E-01 0.00722  3.28735E-01 0.00323  1.25011E+00 0.02493  8.29114E+00 0.10397 ];

% Adjoint weighted time constants using IFP:

ADJ_IFP_GEN_TIME          (idx, [1:   6]) = [  3.15859E-07 0.13558  3.15824E-07 0.13567  3.04114E-07 0.46872 ];
ADJ_IFP_LIFETIME          (idx, [1:   6]) = [  3.38078E-07 0.13594  3.38043E-07 0.13603  3.25385E-07 0.46798 ];
ADJ_IFP_IMP_BETA_EFF      (idx, [1:  14]) = [  2.60657E-03 0.30880  0.00000E+00 0.0E+00  5.25634E-04 0.56187  7.61725E-04 0.34948  1.01158E-03 0.40842  2.51155E-04 0.62379  5.64668E-05 1.00000 ];
ADJ_IFP_IMP_LAMBDA        (idx, [1:  14]) = [  3.88850E-01 0.39089  0.00000E+00 0.0E+00  3.01781E-02 0.00256  1.12057E-01 0.01333  3.35575E-01 0.01385  1.00748E+00 0.15444  3.00280E+00 0.0E+00 ];
ADJ_IFP_ANA_BETA_EFF      (idx, [1:  14]) = [  2.62762E-03 0.30412  0.00000E+00 0.0E+00  4.27842E-04 0.58685  7.64263E-04 0.33663  1.07868E-03 0.38798  2.79217E-04 0.59323  7.76172E-05 1.00000 ];
ADJ_IFP_ANA_LAMBDA        (idx, [1:  14]) = [  3.99401E-01 0.38284  0.00000E+00 0.0E+00  3.01781E-02 0.00256  1.12066E-01 0.01330  3.35517E-01 0.01388  1.00748E+00 0.15444  3.00280E+00 0.0E+00 ];
ADJ_IFP_ROSSI_ALPHA       (idx, [1:   2]) = [ -8.07016E+03 0.27670 ];

% Adjoint weighted time constants using perturbation technique:

ADJ_PERT_GEN_TIME         (idx, [1:   2]) = [  4.21526E-07 0.01092 ];
ADJ_PERT_LIFETIME         (idx, [1:   2]) = [  4.49278E-07 0.00891 ];
ADJ_PERT_BETA_EFF         (idx, [1:   2]) = [  3.89457E-03 0.02301 ];
ADJ_PERT_ROSSI_ALPHA      (idx, [1:   2]) = [ -9.27987E+03 0.02996 ];

% Inverse neutron speed :

ANA_INV_SPD               (idx, [1:   2]) = [  1.31470E-08 0.01300 ];

% Analog slowing-down and thermal neutron lifetime (total/prompt/delayed):

ANA_SLOW_TIME             (idx, [1:   6]) = [  9.70867E-05 0.02791  9.71468E-05 0.02793  1.67914E-05 0.46323 ];
ANA_THERM_TIME            (idx, [1:   6]) = [  4.09292E-05 0.03731  4.08230E-05 0.03792  8.04247E-06 0.57212 ];
ANA_THERM_FRAC            (idx, [1:   6]) = [  3.65055E-03 0.03729  3.63563E-03 0.03832  7.09272E-03 0.47871 ];
ANA_DELAYED_EMTIME        (idx, [1:   2]) = [  9.65646E+00 0.06980 ];
ANA_MEAN_NCOL             (idx, [1:   4]) = [  6.39582E+01 0.00331  3.47501E+01 0.00473 ];

% Group constant generation:

GC_UNIVERSE_NAME          (idx, [1:  1])  = '0' ;

% Micro- and macro-group structures:

MICRO_NG                  (idx, 1)        = 70 ;
MICRO_E                   (idx, [1:  71]) = [  1.00000E-11  5.00000E-09  1.00000E-08  1.50000E-08  2.00000E-08  2.50000E-08  3.00000E-08  3.50000E-08  4.20000E-08  5.00000E-08  5.80000E-08  6.70000E-08  8.00000E-08  1.00000E-07  1.40000E-07  1.80000E-07  2.20000E-07  2.50000E-07  2.80000E-07  3.00000E-07  3.20000E-07  3.50000E-07  4.00000E-07  5.00000E-07  6.25000E-07  7.80000E-07  8.50000E-07  9.10000E-07  9.50000E-07  9.72000E-07  9.96000E-07  1.02000E-06  1.04500E-06  1.07100E-06  1.09700E-06  1.12300E-06  1.15000E-06  1.30000E-06  1.50000E-06  1.85500E-06  2.10000E-06  2.60000E-06  3.30000E-06  4.00000E-06  9.87700E-06  1.59680E-05  2.77000E-05  4.80520E-05  7.55014E-05  1.48728E-04  3.67262E-04  9.06898E-04  1.42510E-03  2.23945E-03  3.51910E-03  5.50000E-03  9.11800E-03  1.50300E-02  2.47800E-02  4.08500E-02  6.74300E-02  1.11000E-01  1.83000E-01  3.02500E-01  5.00000E-01  8.21000E-01  1.35300E+00  2.23100E+00  3.67900E+00  6.06550E+00  2.00000E+01 ];

MACRO_NG                  (idx, 1)        = 2 ;
MACRO_E                   (idx, [1:   3]) = [  1.00000E+37  6.25000E-07  0.00000E+00 ];

% Micro-group spectrum:

INF_MICRO_FLX             (idx, [1: 140]) = [  8.51937E+04 0.0E+00  3.61956E+05 0.0E+00  8.68719E+05 0.0E+00  1.24928E+06 0.0E+00  1.58611E+06 0.0E+00  3.30701E+06 0.0E+00  3.34013E+06 0.0E+00  4.14645E+06 0.0E+00  4.62286E+06 0.0E+00  4.31031E+06 0.0E+00  3.54912E+06 0.0E+00  2.67660E+06 0.0E+00  3.49176E+06 0.0E+00  2.17243E+06 0.0E+00  1.22774E+06 0.0E+00  9.78938E+05 0.0E+00  3.18078E+05 0.0E+00  9.40961E+05 0.0E+00  8.30944E+05 0.0E+00  1.11421E+06 0.0E+00  7.26386E+05 0.0E+00  4.33303E+05 0.0E+00  2.49036E+05 0.0E+00  2.55296E+05 0.0E+00  2.20052E+05 0.0E+00  1.63411E+05 0.0E+00  2.33906E+05 0.0E+00  3.81164E+04 0.0E+00  3.99551E+04 0.0E+00  3.06412E+04 0.0E+00  1.63063E+04 0.0E+00  2.36339E+04 0.0E+00  1.42428E+04 0.0E+00  1.05951E+04 0.0E+00  2.01183E+03 0.0E+00  1.85193E+03 0.0E+00  1.83633E+03 0.0E+00  1.76660E+03 0.0E+00  1.78039E+03 0.0E+00  1.73240E+03 0.0E+00  1.71776E+03 0.0E+00  1.51872E+03 0.0E+00  2.87939E+03 0.0E+00  4.13738E+03 0.0E+00  4.89975E+03 0.0E+00  1.04117E+04 0.0E+00  8.23437E+03 0.0E+00  5.82225E+03 0.0E+00  2.52726E+03 0.0E+00  1.23729E+03 0.0E+00  7.26929E+02 0.0E+00  6.63618E+02 0.0E+00  9.39704E+02 0.0E+00  9.28468E+02 0.0E+00  1.02497E+03 0.0E+00  6.63597E+02 0.0E+00  3.87724E+02 0.0E+00  1.01515E+02 0.0E+00  4.26986E+01 0.0E+00  1.89619E+01 0.0E+00  2.85393E+01 0.0E+00  1.88169E+01 0.0E+00  6.80591E+00 0.0E+00  2.66049E+00 0.0E+00  3.68506E+00 0.0E+00  3.89300E+00 0.0E+00  1.26220E+00 0.0E+00  1.19428E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Integral parameters:

INF_KINF                  (idx, [1:   2]) = [  1.08944E+00 0.0E+00 ];

% Flux spectra in infinite geometry:

INF_FLX                   (idx, [1:   4]) = [  2.17711E+02 0.0E+00  1.16588E-01 0.0E+00 ];
INF_FISS_FLX              (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Reaction cross sections:

INF_TOT                   (idx, [1:   4]) = [  2.93272E-01 0.0E+00  4.64301E-01 0.0E+00 ];
INF_CAPT                  (idx, [1:   4]) = [  2.82716E-03 0.0E+00  2.77069E-02 0.0E+00 ];
INF_ABS                   (idx, [1:   4]) = [  4.50481E-03 0.0E+00  2.79060E-02 0.0E+00 ];
INF_FISS                  (idx, [1:   4]) = [  1.67765E-03 0.0E+00  1.99038E-04 0.0E+00 ];
INF_NSF                   (idx, [1:   4]) = [  4.90654E-03 0.0E+00  5.70335E-04 0.0E+00 ];
INF_NUBAR                 (idx, [1:   4]) = [  2.92464E+00 0.0E+00  2.86546E+00 0.0E+00 ];
INF_KAPPA                 (idx, [1:   4]) = [  2.08104E+02 0.0E+00  2.07948E+02 0.0E+00 ];
INF_INVV                  (idx, [1:   4]) = [  1.25265E-08 0.0E+00  1.18040E-06 0.0E+00 ];

% Total scattering cross sections:

INF_SCATT0                (idx, [1:   4]) = [  2.88774E-01 0.0E+00  4.35866E-01 0.0E+00 ];
INF_SCATT1                (idx, [1:   4]) = [  1.98493E-02 0.0E+00  7.83737E-03 0.0E+00 ];
INF_SCATT2                (idx, [1:   4]) = [  7.70999E-03 0.0E+00  2.13246E-03 0.0E+00 ];
INF_SCATT3                (idx, [1:   4]) = [  2.54906E-03 0.0E+00  1.12578E-03 0.0E+00 ];
INF_SCATT4                (idx, [1:   4]) = [  1.25908E-03 0.0E+00  1.80139E-03 0.0E+00 ];
INF_SCATT5                (idx, [1:   4]) = [  4.82794E-04 0.0E+00  1.87204E-04 0.0E+00 ];
INF_SCATT6                (idx, [1:   4]) = [  1.96055E-04 0.0E+00  2.05211E-03 0.0E+00 ];
INF_SCATT7                (idx, [1:   4]) = [  2.73600E-05 0.0E+00  1.29837E-04 0.0E+00 ];

% Total scattering production cross sections:

INF_SCATTP0               (idx, [1:   4]) = [  2.88783E-01 0.0E+00  4.35866E-01 0.0E+00 ];
INF_SCATTP1               (idx, [1:   4]) = [  1.98497E-02 0.0E+00  7.83737E-03 0.0E+00 ];
INF_SCATTP2               (idx, [1:   4]) = [  7.70983E-03 0.0E+00  2.13246E-03 0.0E+00 ];
INF_SCATTP3               (idx, [1:   4]) = [  2.54935E-03 0.0E+00  1.12578E-03 0.0E+00 ];
INF_SCATTP4               (idx, [1:   4]) = [  1.25914E-03 0.0E+00  1.80139E-03 0.0E+00 ];
INF_SCATTP5               (idx, [1:   4]) = [  4.82588E-04 0.0E+00  1.87204E-04 0.0E+00 ];
INF_SCATTP6               (idx, [1:   4]) = [  1.95937E-04 0.0E+00  2.05211E-03 0.0E+00 ];
INF_SCATTP7               (idx, [1:   4]) = [  2.72803E-05 0.0E+00  1.29837E-04 0.0E+00 ];

% Diffusion parameters:

INF_TRANSPXS              (idx, [1:   4]) = [  2.35652E-01 0.0E+00  4.55397E-01 0.0E+00 ];
INF_DIFFCOEF              (idx, [1:   4]) = [  1.41451E+00 0.0E+00  7.31962E-01 0.0E+00 ];

% Reduced absoption and removal:

INF_RABSXS                (idx, [1:   4]) = [  4.49522E-03 0.0E+00  2.79060E-02 0.0E+00 ];
INF_REMXS                 (idx, [1:   4]) = [  4.52291E-03 0.0E+00  4.57226E-02 0.0E+00 ];

% Poison cross sections:

INF_I135_YIELD            (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_XE135_YIELD           (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_PM147_YIELD           (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_PM148_YIELD           (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_PM148M_YIELD          (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_PM149_YIELD           (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_SM149_YIELD           (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_I135_MICRO_ABS        (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_XE135_MICRO_ABS       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_PM147_MICRO_ABS       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_PM148_MICRO_ABS       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_PM148M_MICRO_ABS      (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_PM149_MICRO_ABS       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_SM149_MICRO_ABS       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_XE135_MACRO_ABS       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_SM149_MACRO_ABS       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Fission spectra:

INF_CHIT                  (idx, [1:   4]) = [  1.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_CHIP                  (idx, [1:   4]) = [  1.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
INF_CHID                  (idx, [1:   4]) = [  1.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Scattering matrixes:

INF_S0                    (idx, [1:   8]) = [  2.88749E-01 0.0E+00  2.45316E-05 0.0E+00  1.72879E-02 0.0E+00  4.18578E-01 0.0E+00 ];
INF_S1                    (idx, [1:   8]) = [  1.98550E-02 0.0E+00 -5.64691E-06 0.0E+00 -1.86301E-03 0.0E+00  9.70038E-03 0.0E+00 ];
INF_S2                    (idx, [1:   8]) = [  7.71086E-03 0.0E+00 -8.74100E-07 0.0E+00 -1.12469E-03 0.0E+00  3.25715E-03 0.0E+00 ];
INF_S3                    (idx, [1:   8]) = [  2.54868E-03 0.0E+00  3.75927E-07 0.0E+00 -3.78529E-04 0.0E+00  1.50431E-03 0.0E+00 ];
INF_S4                    (idx, [1:   8]) = [  1.25960E-03 0.0E+00 -5.23017E-07 0.0E+00 -1.09756E-04 0.0E+00  1.91115E-03 0.0E+00 ];
INF_S5                    (idx, [1:   8]) = [  4.82951E-04 0.0E+00 -1.56670E-07 0.0E+00 -6.08683E-05 0.0E+00  2.48072E-04 0.0E+00 ];
INF_S6                    (idx, [1:   8]) = [  1.95975E-04 0.0E+00  7.90357E-08 0.0E+00  1.46126E-04 0.0E+00  1.90599E-03 0.0E+00 ];
INF_S7                    (idx, [1:   8]) = [  2.73266E-05 0.0E+00  3.33268E-08 0.0E+00  1.70098E-04 0.0E+00 -4.02610E-05 0.0E+00 ];

% Scattering production matrixes:

INF_SP0                   (idx, [1:   8]) = [  2.88759E-01 0.0E+00  2.45316E-05 0.0E+00  1.72879E-02 0.0E+00  4.18578E-01 0.0E+00 ];
INF_SP1                   (idx, [1:   8]) = [  1.98554E-02 0.0E+00 -5.64691E-06 0.0E+00 -1.86301E-03 0.0E+00  9.70038E-03 0.0E+00 ];
INF_SP2                   (idx, [1:   8]) = [  7.71071E-03 0.0E+00 -8.74100E-07 0.0E+00 -1.12469E-03 0.0E+00  3.25715E-03 0.0E+00 ];
INF_SP3                   (idx, [1:   8]) = [  2.54897E-03 0.0E+00  3.75927E-07 0.0E+00 -3.78529E-04 0.0E+00  1.50431E-03 0.0E+00 ];
INF_SP4                   (idx, [1:   8]) = [  1.25966E-03 0.0E+00 -5.23017E-07 0.0E+00 -1.09756E-04 0.0E+00  1.91115E-03 0.0E+00 ];
INF_SP5                   (idx, [1:   8]) = [  4.82745E-04 0.0E+00 -1.56670E-07 0.0E+00 -6.08683E-05 0.0E+00  2.48072E-04 0.0E+00 ];
INF_SP6                   (idx, [1:   8]) = [  1.95858E-04 0.0E+00  7.90357E-08 0.0E+00  1.46126E-04 0.0E+00  1.90599E-03 0.0E+00 ];
INF_SP7                   (idx, [1:   8]) = [  2.72470E-05 0.0E+00  3.33268E-08 0.0E+00  1.70098E-04 0.0E+00 -4.02610E-05 0.0E+00 ];

% Micro-group spectrum:

B1_MICRO_FLX              (idx, [1: 140]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Integral parameters:

B1_KINF                   (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
B1_KEFF                   (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
B1_B2                     (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
B1_ERR                    (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];

% Critical spectra in infinite geometry:

B1_FLX                    (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_FISS_FLX               (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Reaction cross sections:

B1_TOT                    (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_CAPT                   (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_ABS                    (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_FISS                   (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_NSF                    (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_NUBAR                  (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_KAPPA                  (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_INVV                   (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Total scattering cross sections:

B1_SCATT0                 (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATT1                 (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATT2                 (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATT3                 (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATT4                 (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATT5                 (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATT6                 (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATT7                 (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Total scattering production cross sections:

B1_SCATTP0                (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATTP1                (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATTP2                (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATTP3                (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATTP4                (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATTP5                (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATTP6                (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SCATTP7                (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Diffusion parameters:

B1_TRANSPXS               (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_DIFFCOEF               (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Reduced absoption and removal:

B1_RABSXS                 (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_REMXS                  (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Poison cross sections:

B1_I135_YIELD             (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_XE135_YIELD            (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_PM147_YIELD            (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_PM148_YIELD            (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_PM148M_YIELD           (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_PM149_YIELD            (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SM149_YIELD            (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_I135_MICRO_ABS         (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_XE135_MICRO_ABS        (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_PM147_MICRO_ABS        (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_PM148_MICRO_ABS        (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_PM148M_MICRO_ABS       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_PM149_MICRO_ABS        (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SM149_MICRO_ABS        (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_XE135_MACRO_ABS        (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SM149_MACRO_ABS        (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Fission spectra:

B1_CHIT                   (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_CHIP                   (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_CHID                   (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Scattering matrixes:

B1_S0                     (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_S1                     (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_S2                     (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_S3                     (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_S4                     (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_S5                     (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_S6                     (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_S7                     (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Scattering production matrixes:

B1_SP0                    (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SP1                    (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SP2                    (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SP3                    (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SP4                    (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SP5                    (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SP6                    (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
B1_SP7                    (idx, [1:   8]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Additional diffusion parameters:

CMM_TRANSPXS              (idx, [1:   4]) = [  2.22655E-01 0.0E+00  7.25806E-01 0.0E+00 ];
CMM_TRANSPXS_X            (idx, [1:   4]) = [  2.10851E-01 0.0E+00  3.91939E+00 0.0E+00 ];
CMM_TRANSPXS_Y            (idx, [1:   4]) = [  2.09538E-01 0.0E+00  2.10592E-01 0.0E+00 ];
CMM_TRANSPXS_Z            (idx, [1:   4]) = [  2.52610E-01 0.0E+00 -1.14901E+00 0.0E+00 ];
CMM_DIFFCOEF              (idx, [1:   4]) = [  1.49708E+00 0.0E+00  4.59260E-01 0.0E+00 ];
CMM_DIFFCOEF_X            (idx, [1:   4]) = [  1.58089E+00 0.0E+00  8.50473E-02 0.0E+00 ];
CMM_DIFFCOEF_Y            (idx, [1:   4]) = [  1.59080E+00 0.0E+00  1.58284E+00 0.0E+00 ];
CMM_DIFFCOEF_Z            (idx, [1:   4]) = [  1.31956E+00 0.0E+00 -2.90104E-01 0.0E+00 ];

% Delayed neutron parameters (Meulekamp method):

BETA_EFF                  (idx, [1:  14]) = [  3.60878E-03 0.02449  8.43444E-05 0.28466  6.34406E-04 0.11407  5.39316E-04 0.10581  1.51670E-03 0.06640  6.57384E-04 0.12974  1.76628E-04 0.16599 ];
LAMBDA                    (idx, [1:  14]) = [  7.97229E-01 0.08507  1.28495E-02 0.01016  3.00719E-02 0.00061  1.12895E-01 0.00384  3.29856E-01 0.00271  1.26502E+00 0.01223  7.98276E+00 0.07154 ];

