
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
START_DATE                (idx, [1: 24])  = 'Mon Dec 14 13:41:51 2026' ;
COMPLETE_DATE             (idx, [1: 24])  = 'Mon Dec 14 13:42:34 2026' ;

% Run parameters:

POP                       (idx, 1)        = 10000 ;
CYCLES                    (idx, 1)        = 20 ;
SKIP                      (idx, 1)        = 10 ;
BATCH_INTERVAL            (idx, 1)        = 1 ;
SRC_NORM_MODE             (idx, 1)        = 2 ;
SEED                      (idx, 1)        = 1797252111 ;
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

MIN_MACROXS               (idx, [1:   4]) = [  5.00000E-02 0.0E+00  0.00000E+00 0.0E+00 ];
DT_THRESH                 (idx, [1:  2])  = [  9.00000E-01  9.00000E-01 ];
ST_FRAC                   (idx, [1:   4]) = [  2.22336E-03 0.01108  0.00000E+00 0.0E+00 ];
DT_FRAC                   (idx, [1:   4]) = [  9.97777E-01 2.5E-05  0.00000E+00 0.0E+00 ];
DT_EFF                    (idx, [1:   4]) = [  6.52836E-01 0.00083  0.00000E+00 0.0E+00 ];
REA_SAMPLING_EFF          (idx, [1:   4]) = [  1.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
REA_SAMPLING_FAIL         (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
TOT_COL_EFF               (idx, [1:   4]) = [  6.53579E-01 0.00083  0.00000E+00 0.0E+00 ];
AVG_TRACKING_LOOPS        (idx, [1:   8]) = [  2.47960E+00 0.00120  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
AVG_TRACKS                (idx, [1:   4]) = [  6.43228E+01 0.00262  0.00000E+00 0.0E+00 ];
AVG_REAL_COL              (idx, [1:   4]) = [  6.43059E+01 0.00262  0.00000E+00 0.0E+00 ];
AVG_VIRT_COL              (idx, [1:   4]) = [  3.40849E+01 0.00315  0.00000E+00 0.0E+00 ];
AVG_SURF_CROSS            (idx, [1:   4]) = [  2.48856E-02 0.01028  0.00000E+00 0.0E+00 ];
LOST_PARTICLES            (idx, 1)        = 0 ;

% Run statistics:

CYCLE_IDX                 (idx, 1)        = 20 ;
SOURCE_POPULATION         (idx, 1)        = 200266 ;
MEAN_POP_SIZE             (idx, [1:  2])  = [  1.00133E+04 0.00301 ];
MEAN_POP_WGT              (idx, [1:  2])  = [  1.00133E+04 0.00301 ];
SIMULATION_COMPLETED      (idx, 1)        = 1 ;

% Running times:

TOT_CPU_TIME              (idx, 1)        =  7.20766E-01 ;
RUNNING_TIME              (idx, 1)        =  7.21900E-01 ;
INIT_TIME                 (idx, [1:  2])  = [  3.54000E-02  3.54000E-02 ];
PROCESS_TIME              (idx, [1:  2])  = [  5.28333E-03  5.28333E-03 ];
TRANSPORT_CYCLE_TIME      (idx, [1:  3])  = [  6.81217E-01  6.81217E-01  0.00000E+00 ];
MPI_OVERHEAD_TIME         (idx, [1:  2])  = [  0.00000E+00  0.00000E+00 ];
ESTIMATED_RUNNING_TIME    (idx, [1:  2])  = [  7.21850E-01  0.00000E+00 ];
CPU_USAGE                 (idx, 1)        = 0.99843 ;
TRANSPORT_CPU_USAGE       (idx, [1:   2]) = [  9.99256E-01 8.1E-05 ];
OMP_PARALLEL_FRAC         (idx, 1)        =  9.47407E-01 ;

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

NORM_COEF                 (idx, [1:   4]) = [  9.97580E-05 0.00250  0.00000E+00 0.0E+00 ];

% Analog reaction rate estimators:

CONVERSION_RATIO          (idx, [1:   2]) = [  1.11226E+00 0.00388 ];
U235_FISS                 (idx, [1:   4]) = [  3.83623E-03 0.03808  1.05704E-02 0.03785 ];
U238_FISS                 (idx, [1:   4]) = [  4.98774E-02 0.01065  1.37418E-01 0.00946 ];
PU239_FISS                (idx, [1:   4]) = [  2.33005E-01 0.00465  6.42018E-01 0.00275 ];
PU240_FISS                (idx, [1:   4]) = [  2.57757E-02 0.00734  7.10318E-02 0.00738 ];
PU241_FISS                (idx, [1:   4]) = [  3.70280E-02 0.01319  1.02001E-01 0.01165 ];
U235_CAPT                 (idx, [1:   4]) = [  1.13677E-03 0.07134  1.83399E-03 0.07114 ];
U238_CAPT                 (idx, [1:   4]) = [  3.47489E-01 0.00393  5.60718E-01 0.00276 ];
PU239_CAPT                (idx, [1:   4]) = [  6.96014E-02 0.00679  1.12327E-01 0.00735 ];
PU240_CAPT                (idx, [1:   4]) = [  3.82038E-02 0.01625  6.16349E-02 0.01541 ];
PU241_CAPT                (idx, [1:   4]) = [  6.56434E-03 0.02242  1.05939E-02 0.02270 ];

% Neutron balance (particles/weight):

BALA_SRC_NEUTRON_SRC        (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_SRC_NEUTRON_FISS       (idx, [1:  2])  = [ 200266 2.00000E+05 ];
BALA_SRC_NEUTRON_NXN        (idx, [1:  2])  = [ 0 3.85059E+02 ];
BALA_SRC_NEUTRON_VR         (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_SRC_NEUTRON_TOT        (idx, [1:  2])  = [ 200266 2.00385E+05 ];

BALA_LOSS_NEUTRON_CAPT       (idx, [1:  2])  = [ 124160 1.24245E+05 ];
BALA_LOSS_NEUTRON_FISS       (idx, [1:  2])  = [ 72726 7.27598E+04 ];
BALA_LOSS_NEUTRON_LEAK       (idx, [1:  2])  = [ 3380 3.38064E+03 ];
BALA_LOSS_NEUTRON_CUT        (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_LOSS_NEUTRON_TOT        (idx, [1:  2])  = [ 200266 2.00385E+05 ];

BALA_NEUTRON_DIFF            (idx, [1:  2])  = [ 0 4.13274E-09 ];

% Normalized total reaction rates (neutrons):

TOT_POWER                 (idx, [1:   2]) = [  1.21359E-11 0.00126 ];
TOT_POWDENS               (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_GENRATE               (idx, [1:   2]) = [  1.06440E+00 0.00129 ];
TOT_FISSRATE              (idx, [1:   2]) = [  3.63985E-01 0.00126 ];
TOT_CAPTRATE              (idx, [1:   2]) = [  6.19155E-01 0.00076 ];
TOT_ABSRATE               (idx, [1:   2]) = [  9.83139E-01 0.00022 ];
TOT_SRCRATE               (idx, [1:   2]) = [  9.97580E-01 0.00250 ];
TOT_FLUX                  (idx, [1:   2]) = [  2.18826E+02 0.00151 ];
TOT_PHOTON_PRODRATE       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
TOT_LEAKRATE              (idx, [1:   2]) = [  1.68605E-02 0.01266 ];
ALBEDO_LEAKRATE           (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_LOSSRATE              (idx, [1:   2]) = [  1.00000E+00 0.0E+00 ];
TOT_CUTRATE               (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_RR                    (idx, [1:   2]) = [  6.42635E+01 0.00154 ];
INI_FMASS                 (idx, 1)        =  0.00000E+00 ;
TOT_FMASS                 (idx, 1)        =  0.00000E+00 ;

% Fission neutron and energy production:

NUBAR                     (idx, [1:   2]) = [  2.92431E+00 6.4E-05 ];
FISSE                     (idx, [1:   2]) = [  2.08104E+02 2.2E-06 ];

% Criticality eigenvalues:

ANA_KEFF                  (idx, [1:   6]) = [  1.06448E+00 0.00222  1.05984E+00 0.00228  4.13346E-03 0.06015 ];
IMP_KEFF                  (idx, [1:   2]) = [  1.06666E+00 0.00130 ];
COL_KEFF                  (idx, [1:   2]) = [  1.06707E+00 0.00200 ];
ABS_KEFF                  (idx, [1:   2]) = [  1.06666E+00 0.00130 ];
ABS_KINF                  (idx, [1:   2]) = [  1.08499E+00 0.00128 ];
GEOM_ALBEDO               (idx, [1:   6]) = [  1.00000E+00 0.0E+00  1.00000E+00 0.0E+00  1.00000E+00 0.0E+00 ];

% ALF (Average lethargy of neutrons causing fission):
% Based on E0 = 2.000000E+01 MeV

ANA_ALF                   (idx, [1:   2]) = [  5.06648E+00 0.00184 ];
IMP_ALF                   (idx, [1:   2]) = [  5.04142E+00 0.00099 ];

% EALF (Energy corresponding to average lethargy of neutrons causing fission):

ANA_EALF                  (idx, [1:   2]) = [  1.26195E-01 0.00921 ];
IMP_EALF                  (idx, [1:   2]) = [  1.29322E-01 0.00501 ];

% AFGE (Average energy of neutrons causing fission):

ANA_AFGE                  (idx, [1:   2]) = [  8.31575E-01 0.00653 ];
IMP_AFGE                  (idx, [1:   2]) = [  8.38008E-01 0.00256 ];

% Forward-weighted delayed neutron parameters:

FWD_ANA_BETA_ZERO         (idx, [1:  14]) = [  4.35808E-03 0.03551  7.96443E-05 0.23116  8.42938E-04 0.07865  6.51436E-04 0.06133  1.77813E-03 0.05628  8.14567E-04 0.09002  1.91367E-04 0.15634 ];
FWD_ANA_LAMBDA            (idx, [1:  14]) = [  7.57153E-01 0.07137  7.62017E-03 0.18749  3.00880E-02 0.00049  1.12352E-01 0.00299  3.27138E-01 0.00240  1.20761E+00 0.01515  7.90085E+00 0.09325 ];

% Beta-eff using Meulekamp's method:

ADJ_MEULEKAMP_BETA_EFF    (idx, [1:  14]) = [  3.89871E-03 0.04633  5.69130E-05 0.25945  8.25733E-04 0.09626  5.50583E-04 0.10393  1.47211E-03 0.07062  7.54526E-04 0.10663  2.38849E-04 0.24822 ];
ADJ_MEULEKAMP_LAMBDA      (idx, [1:  14]) = [  8.46361E-01 0.11455  1.26755E-02 0.00802  3.00978E-02 0.00073  1.12354E-01 0.00388  3.26451E-01 0.00312  1.21194E+00 0.01776  8.53780E+00 0.06706 ];

% Adjoint weighted time constants using Nauchi's method:

ADJ_NAUCHI_GEN_TIME       (idx, [1:   6]) = [  4.58318E-07 0.01731  4.58079E-07 0.01783  5.03182E-07 0.14302 ];
ADJ_NAUCHI_LIFETIME       (idx, [1:   6]) = [  4.87862E-07 0.01738  4.87607E-07 0.01788  5.35408E-07 0.14293 ];
ADJ_NAUCHI_BETA_EFF       (idx, [1:  14]) = [  3.77246E-03 0.06617  6.97862E-05 0.50841  7.85328E-04 0.16318  5.38590E-04 0.12865  1.55142E-03 0.06981  6.48548E-04 0.17125  1.78782E-04 0.31538 ];
ADJ_NAUCHI_LAMBDA         (idx, [1:  14]) = [  7.61733E-01 0.12863  1.26208E-02 0.01107  3.00294E-02 0.00067  1.13007E-01 0.00686  3.25512E-01 0.00642  1.12747E+00 0.04319  9.33371E+00 0.07140 ];

% Adjoint weighted time constants using IFP:

ADJ_IFP_GEN_TIME          (idx, [1:   6]) = [  3.17150E-07 0.14175  3.15783E-07 0.14242  3.23458E-07 0.47124 ];
ADJ_IFP_LIFETIME          (idx, [1:   6]) = [  3.37041E-07 0.14168  3.35590E-07 0.14235  3.43985E-07 0.47011 ];
ADJ_IFP_IMP_BETA_EFF      (idx, [1:  14]) = [  2.87663E-03 0.26368  0.00000E+00 0.0E+00  6.11469E-04 0.58225  4.21048E-04 0.61406  1.24963E-03 0.39493  1.96004E-04 0.50277  3.98480E-04 0.73019 ];
ADJ_IFP_IMP_LAMBDA        (idx, [1:  14]) = [  1.58537E+00 0.57295  0.00000E+00 0.0E+00  3.00672E-02 0.00317  1.13689E-01 0.01916  3.30511E-01 0.01280  9.66445E-01 0.09450  1.03351E+01 0.03445 ];
ADJ_IFP_ANA_BETA_EFF      (idx, [1:  14]) = [  2.84966E-03 0.27608  0.00000E+00 0.0E+00  6.12971E-04 0.59034  4.22357E-04 0.54987  1.26539E-03 0.39513  1.96428E-04 0.46056  3.52516E-04 0.74129 ];
ADJ_IFP_ANA_LAMBDA        (idx, [1:  14]) = [  1.46610E+00 0.57524  0.00000E+00 0.0E+00  3.00672E-02 0.00317  1.13632E-01 0.01902  3.30292E-01 0.01303  9.91593E-01 0.09568  1.03351E+01 0.03445 ];
ADJ_IFP_ROSSI_ALPHA       (idx, [1:   2]) = [ -1.00136E+04 0.23983 ];

% Adjoint weighted time constants using perturbation technique:

ADJ_PERT_GEN_TIME         (idx, [1:   2]) = [  4.36134E-07 0.00638 ];
ADJ_PERT_LIFETIME         (idx, [1:   2]) = [  4.64208E-07 0.00587 ];
ADJ_PERT_BETA_EFF         (idx, [1:   2]) = [  3.68713E-03 0.02809 ];
ADJ_PERT_ROSSI_ALPHA      (idx, [1:   2]) = [ -8.47279E+03 0.03126 ];

% Inverse neutron speed :

ANA_INV_SPD               (idx, [1:   2]) = [  1.29460E-08 0.00807 ];

% Analog slowing-down and thermal neutron lifetime (total/prompt/delayed):

ANA_SLOW_TIME             (idx, [1:   6]) = [  9.79473E-05 0.01986  9.78872E-05 0.01994  1.08686E-05 0.69290 ];
ANA_THERM_TIME            (idx, [1:   6]) = [  3.98240E-05 0.04609  3.99283E-05 0.04605  1.49043E-06 0.70850 ];
ANA_THERM_FRAC            (idx, [1:   6]) = [  3.52353E-03 0.04526  3.52391E-03 0.04525  2.65917E-03 0.72643 ];
ANA_DELAYED_EMTIME        (idx, [1:   2]) = [  9.44373E+00 0.07474 ];
ANA_MEAN_NCOL             (idx, [1:   4]) = [  6.43059E+01 0.00262  3.53082E+01 0.00398 ];

% Group constant generation:

GC_UNIVERSE_NAME          (idx, [1:  1])  = '0' ;

% Micro- and macro-group structures:

MICRO_NG                  (idx, 1)        = 70 ;
MICRO_E                   (idx, [1:  71]) = [  1.00000E-11  5.00000E-09  1.00000E-08  1.50000E-08  2.00000E-08  2.50000E-08  3.00000E-08  3.50000E-08  4.20000E-08  5.00000E-08  5.80000E-08  6.70000E-08  8.00000E-08  1.00000E-07  1.40000E-07  1.80000E-07  2.20000E-07  2.50000E-07  2.80000E-07  3.00000E-07  3.20000E-07  3.50000E-07  4.00000E-07  5.00000E-07  6.25000E-07  7.80000E-07  8.50000E-07  9.10000E-07  9.50000E-07  9.72000E-07  9.96000E-07  1.02000E-06  1.04500E-06  1.07100E-06  1.09700E-06  1.12300E-06  1.15000E-06  1.30000E-06  1.50000E-06  1.85500E-06  2.10000E-06  2.60000E-06  3.30000E-06  4.00000E-06  9.87700E-06  1.59680E-05  2.77000E-05  4.80520E-05  7.55014E-05  1.48728E-04  3.67262E-04  9.06898E-04  1.42510E-03  2.23945E-03  3.51910E-03  5.50000E-03  9.11800E-03  1.50300E-02  2.47800E-02  4.08500E-02  6.74300E-02  1.11000E-01  1.83000E-01  3.02500E-01  5.00000E-01  8.21000E-01  1.35300E+00  2.23100E+00  3.67900E+00  6.06550E+00  2.00000E+01 ];

MACRO_NG                  (idx, 1)        = 2 ;
MACRO_E                   (idx, [1:   3]) = [  1.00000E+37  6.25000E-07  0.00000E+00 ];

% Micro-group spectrum:

INF_MICRO_FLX             (idx, [1: 140]) = [  8.46133E+04 0.0E+00  3.61122E+05 0.0E+00  8.62614E+05 0.0E+00  1.25377E+06 0.0E+00  1.59641E+06 0.0E+00  3.29974E+06 0.0E+00  3.36072E+06 0.0E+00  4.17172E+06 0.0E+00  4.65464E+06 0.0E+00  4.33480E+06 0.0E+00  3.57009E+06 0.0E+00  2.69073E+06 0.0E+00  3.50185E+06 0.0E+00  2.18735E+06 0.0E+00  1.23035E+06 0.0E+00  9.80442E+05 0.0E+00  3.19727E+05 0.0E+00  9.48699E+05 0.0E+00  8.38743E+05 0.0E+00  1.12509E+06 0.0E+00  7.33321E+05 0.0E+00  4.34899E+05 0.0E+00  2.47840E+05 0.0E+00  2.52482E+05 0.0E+00  2.17390E+05 0.0E+00  1.61227E+05 0.0E+00  2.27919E+05 0.0E+00  3.67579E+04 0.0E+00  4.01102E+04 0.0E+00  3.09323E+04 0.0E+00  1.55405E+04 0.0E+00  2.31141E+04 0.0E+00  1.36626E+04 0.0E+00  1.01316E+04 0.0E+00  1.73910E+03 0.0E+00  1.82208E+03 0.0E+00  1.73881E+03 0.0E+00  1.83515E+03 0.0E+00  1.73811E+03 0.0E+00  1.64538E+03 0.0E+00  1.63313E+03 0.0E+00  1.50332E+03 0.0E+00  2.53162E+03 0.0E+00  4.06522E+03 0.0E+00  4.79405E+03 0.0E+00  9.71726E+03 0.0E+00  7.27012E+03 0.0E+00  4.77585E+03 0.0E+00  2.36888E+03 0.0E+00  1.21549E+03 0.0E+00  7.92543E+02 0.0E+00  6.92294E+02 0.0E+00  9.52613E+02 0.0E+00  7.63707E+02 0.0E+00  9.42547E+02 0.0E+00  7.92165E+02 0.0E+00  4.67029E+02 0.0E+00  1.77894E+02 0.0E+00  4.17381E+01 0.0E+00  3.84674E+01 0.0E+00  9.22541E+00 0.0E+00  4.22312E+00 0.0E+00  6.23368E+00 0.0E+00  5.10482E+00 0.0E+00  5.39048E+00 0.0E+00  4.87108E+00 0.0E+00  9.75077E-01 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Integral parameters:

INF_KINF                  (idx, [1:   2]) = [  1.08496E+00 0.0E+00 ];

% Flux spectra in infinite geometry:

INF_FLX                   (idx, [1:   4]) = [  2.18736E+02 0.0E+00  1.06379E-01 0.0E+00 ];
INF_FISS_FLX              (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Reaction cross sections:

INF_TOT                   (idx, [1:   4]) = [  2.93591E-01 0.0E+00  4.81122E-01 0.0E+00 ];
INF_CAPT                  (idx, [1:   4]) = [  2.81675E-03 0.0E+00  2.93003E-02 0.0E+00 ];
INF_ABS                   (idx, [1:   4]) = [  4.48082E-03 0.0E+00  2.95137E-02 0.0E+00 ];
INF_FISS                  (idx, [1:   4]) = [  1.66407E-03 0.0E+00  2.13398E-04 0.0E+00 ];
INF_NSF                   (idx, [1:   4]) = [  4.86625E-03 0.0E+00  6.11717E-04 0.0E+00 ];
INF_NUBAR                 (idx, [1:   4]) = [  2.92431E+00 0.0E+00  2.86656E+00 0.0E+00 ];
INF_KAPPA                 (idx, [1:   4]) = [  2.08104E+02 0.0E+00  2.08005E+02 0.0E+00 ];
INF_INVV                  (idx, [1:   4]) = [  1.23695E-08 0.0E+00  1.20085E-06 0.0E+00 ];

% Total scattering cross sections:

INF_SCATT0                (idx, [1:   4]) = [  2.89111E-01 0.0E+00  4.51081E-01 0.0E+00 ];
INF_SCATT1                (idx, [1:   4]) = [  1.97290E-02 0.0E+00  8.00947E-03 0.0E+00 ];
INF_SCATT2                (idx, [1:   4]) = [  7.61345E-03 0.0E+00  3.59323E-04 0.0E+00 ];
INF_SCATT3                (idx, [1:   4]) = [  2.44168E-03 0.0E+00  7.29057E-04 0.0E+00 ];
INF_SCATT4                (idx, [1:   4]) = [  1.19475E-03 0.0E+00 -6.26458E-04 0.0E+00 ];
INF_SCATT5                (idx, [1:   4]) = [  4.65802E-04 0.0E+00  1.41037E-03 0.0E+00 ];
INF_SCATT6                (idx, [1:   4]) = [  1.98936E-04 0.0E+00  4.63934E-04 0.0E+00 ];
INF_SCATT7                (idx, [1:   4]) = [  7.21568E-05 0.0E+00 -1.27859E-03 0.0E+00 ];

% Total scattering production cross sections:

INF_SCATTP0               (idx, [1:   4]) = [  2.89120E-01 0.0E+00  4.51081E-01 0.0E+00 ];
INF_SCATTP1               (idx, [1:   4]) = [  1.97292E-02 0.0E+00  8.00947E-03 0.0E+00 ];
INF_SCATTP2               (idx, [1:   4]) = [  7.61360E-03 0.0E+00  3.59323E-04 0.0E+00 ];
INF_SCATTP3               (idx, [1:   4]) = [  2.44143E-03 0.0E+00  7.29057E-04 0.0E+00 ];
INF_SCATTP4               (idx, [1:   4]) = [  1.19495E-03 0.0E+00 -6.26458E-04 0.0E+00 ];
INF_SCATTP5               (idx, [1:   4]) = [  4.65637E-04 0.0E+00  1.41037E-03 0.0E+00 ];
INF_SCATTP6               (idx, [1:   4]) = [  1.98977E-04 0.0E+00  4.63934E-04 0.0E+00 ];
INF_SCATTP7               (idx, [1:   4]) = [  7.20287E-05 0.0E+00 -1.27859E-03 0.0E+00 ];

% Diffusion parameters:

INF_TRANSPXS              (idx, [1:   4]) = [  2.35964E-01 0.0E+00  4.72056E-01 0.0E+00 ];
INF_DIFFCOEF              (idx, [1:   4]) = [  1.41264E+00 0.0E+00  7.06130E-01 0.0E+00 ];

% Reduced absoption and removal:

INF_RABSXS                (idx, [1:   4]) = [  4.47204E-03 0.0E+00  2.95137E-02 0.0E+00 ];
INF_REMXS                 (idx, [1:   4]) = [  4.50288E-03 0.0E+00  4.75855E-02 0.0E+00 ];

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

INF_S0                    (idx, [1:   8]) = [  2.89088E-01 0.0E+00  2.32570E-05 0.0E+00  1.75450E-02 0.0E+00  4.33536E-01 0.0E+00 ];
INF_S1                    (idx, [1:   8]) = [  1.97358E-02 0.0E+00 -6.72212E-06 0.0E+00 -1.12366E-03 0.0E+00  9.13313E-03 0.0E+00 ];
INF_S2                    (idx, [1:   8]) = [  7.61343E-03 0.0E+00  2.21793E-08 0.0E+00 -1.10043E-03 0.0E+00  1.45975E-03 0.0E+00 ];
INF_S3                    (idx, [1:   8]) = [  2.44201E-03 0.0E+00 -3.30793E-07 0.0E+00 -3.51498E-04 0.0E+00  1.08056E-03 0.0E+00 ];
INF_S4                    (idx, [1:   8]) = [  1.19417E-03 0.0E+00  5.79384E-07 0.0E+00 -3.78472E-04 0.0E+00 -2.47986E-04 0.0E+00 ];
INF_S5                    (idx, [1:   8]) = [  4.66339E-04 0.0E+00 -5.36680E-07 0.0E+00 -2.04499E-04 0.0E+00  1.61487E-03 0.0E+00 ];
INF_S6                    (idx, [1:   8]) = [  1.98778E-04 0.0E+00  1.57925E-07 0.0E+00  4.42611E-04 0.0E+00  2.13228E-05 0.0E+00 ];
INF_S7                    (idx, [1:   8]) = [  7.22537E-05 0.0E+00 -9.69133E-08 0.0E+00  5.10858E-05 0.0E+00 -1.32967E-03 0.0E+00 ];

% Scattering production matrixes:

INF_SP0                   (idx, [1:   8]) = [  2.89097E-01 0.0E+00  2.32570E-05 0.0E+00  1.75450E-02 0.0E+00  4.33536E-01 0.0E+00 ];
INF_SP1                   (idx, [1:   8]) = [  1.97359E-02 0.0E+00 -6.72212E-06 0.0E+00 -1.12366E-03 0.0E+00  9.13313E-03 0.0E+00 ];
INF_SP2                   (idx, [1:   8]) = [  7.61357E-03 0.0E+00  2.21793E-08 0.0E+00 -1.10043E-03 0.0E+00  1.45975E-03 0.0E+00 ];
INF_SP3                   (idx, [1:   8]) = [  2.44176E-03 0.0E+00 -3.30793E-07 0.0E+00 -3.51498E-04 0.0E+00  1.08056E-03 0.0E+00 ];
INF_SP4                   (idx, [1:   8]) = [  1.19437E-03 0.0E+00  5.79384E-07 0.0E+00 -3.78472E-04 0.0E+00 -2.47986E-04 0.0E+00 ];
INF_SP5                   (idx, [1:   8]) = [  4.66173E-04 0.0E+00 -5.36680E-07 0.0E+00 -2.04499E-04 0.0E+00  1.61487E-03 0.0E+00 ];
INF_SP6                   (idx, [1:   8]) = [  1.98819E-04 0.0E+00  1.57925E-07 0.0E+00  4.42611E-04 0.0E+00  2.13228E-05 0.0E+00 ];
INF_SP7                   (idx, [1:   8]) = [  7.21257E-05 0.0E+00 -9.69133E-08 0.0E+00  5.10858E-05 0.0E+00 -1.32967E-03 0.0E+00 ];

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

CMM_TRANSPXS              (idx, [1:   4]) = [  2.21594E-01 0.0E+00 -4.76590E-01 0.0E+00 ];
CMM_TRANSPXS_X            (idx, [1:   4]) = [  2.08528E-01 0.0E+00 -6.21666E-01 0.0E+00 ];
CMM_TRANSPXS_Y            (idx, [1:   4]) = [  2.08893E-01 0.0E+00 -7.15257E-01 0.0E+00 ];
CMM_TRANSPXS_Z            (idx, [1:   4]) = [  2.52804E-01 0.0E+00 -3.04133E-01 0.0E+00 ];
CMM_DIFFCOEF              (idx, [1:   4]) = [  1.50425E+00 0.0E+00 -6.99413E-01 0.0E+00 ];
CMM_DIFFCOEF_X            (idx, [1:   4]) = [  1.59850E+00 0.0E+00 -5.36194E-01 0.0E+00 ];
CMM_DIFFCOEF_Y            (idx, [1:   4]) = [  1.59571E+00 0.0E+00 -4.66033E-01 0.0E+00 ];
CMM_DIFFCOEF_Z            (idx, [1:   4]) = [  1.31855E+00 0.0E+00 -1.09601E+00 0.0E+00 ];

% Delayed neutron parameters (Meulekamp method):

BETA_EFF                  (idx, [1:  14]) = [  3.89871E-03 0.04633  5.69130E-05 0.25945  8.25733E-04 0.09626  5.50583E-04 0.10393  1.47211E-03 0.07062  7.54526E-04 0.10663  2.38849E-04 0.24822 ];
LAMBDA                    (idx, [1:  14]) = [  8.46361E-01 0.11455  1.26755E-02 0.00802  3.00978E-02 0.00073  1.12354E-01 0.00388  3.26451E-01 0.00312  1.21194E+00 0.01776  8.53780E+00 0.06706 ];

