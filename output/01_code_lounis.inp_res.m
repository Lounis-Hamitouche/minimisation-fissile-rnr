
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
START_DATE                (idx, [1: 24])  = 'Sun Dec 13 15:16:35 2026' ;
COMPLETE_DATE             (idx, [1: 24])  = 'Sun Dec 13 15:17:17 2026' ;

% Run parameters:

POP                       (idx, 1)        = 10000 ;
CYCLES                    (idx, 1)        = 20 ;
SKIP                      (idx, 1)        = 10 ;
BATCH_INTERVAL            (idx, 1)        = 1 ;
SRC_NORM_MODE             (idx, 1)        = 2 ;
SEED                      (idx, 1)        = 1797171395 ;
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
ST_FRAC                   (idx, [1:   4]) = [  2.22773E-03 0.01035  0.00000E+00 0.0E+00 ];
DT_FRAC                   (idx, [1:   4]) = [  9.97772E-01 2.3E-05  0.00000E+00 0.0E+00 ];
DT_EFF                    (idx, [1:   4]) = [  6.49754E-01 0.00115  0.00000E+00 0.0E+00 ];
REA_SAMPLING_EFF          (idx, [1:   4]) = [  1.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
REA_SAMPLING_FAIL         (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
TOT_COL_EFF               (idx, [1:   4]) = [  6.50506E-01 0.00114  0.00000E+00 0.0E+00 ];
AVG_TRACKING_LOOPS        (idx, [1:   8]) = [  2.47806E+00 0.00131  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
AVG_TRACKS                (idx, [1:   4]) = [  6.40191E+01 0.00265  0.00000E+00 0.0E+00 ];
AVG_REAL_COL              (idx, [1:   4]) = [  6.40018E+01 0.00265  0.00000E+00 0.0E+00 ];
AVG_VIRT_COL              (idx, [1:   4]) = [  3.43892E+01 0.00451  0.00000E+00 0.0E+00 ];
AVG_SURF_CROSS            (idx, [1:   4]) = [  2.50659E-02 0.01642  0.00000E+00 0.0E+00 ];
LOST_PARTICLES            (idx, 1)        = 0 ;

% Run statistics:

CYCLE_IDX                 (idx, 1)        = 20 ;
SOURCE_POPULATION         (idx, 1)        = 199902 ;
MEAN_POP_SIZE             (idx, [1:  2])  = [  9.99510E+03 0.00469 ];
MEAN_POP_WGT              (idx, [1:  2])  = [  9.99510E+03 0.00469 ];
SIMULATION_COMPLETED      (idx, 1)        = 1 ;

% Running times:

TOT_CPU_TIME              (idx, 1)        =  6.93384E-01 ;
RUNNING_TIME              (idx, 1)        =  6.98617E-01 ;
INIT_TIME                 (idx, [1:  2])  = [  3.75167E-02  3.75167E-02 ];
PROCESS_TIME              (idx, [1:  2])  = [  5.45000E-03  5.45000E-03 ];
TRANSPORT_CYCLE_TIME      (idx, [1:  3])  = [  6.55633E-01  6.55633E-01  0.00000E+00 ];
MPI_OVERHEAD_TIME         (idx, [1:  2])  = [  0.00000E+00  0.00000E+00 ];
ESTIMATED_RUNNING_TIME    (idx, [1:  2])  = [  6.98583E-01  0.00000E+00 ];
CPU_USAGE                 (idx, 1)        = 0.99251 ;
TRANSPORT_CPU_USAGE       (idx, [1:   2]) = [  9.94080E-01 0.00197 ];
OMP_PARALLEL_FRAC         (idx, 1)        =  9.43054E-01 ;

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

NORM_COEF                 (idx, [1:   4]) = [  9.97797E-05 0.00218  0.00000E+00 0.0E+00 ];

% Analog reaction rate estimators:

CONVERSION_RATIO          (idx, [1:   2]) = [  1.11102E+00 0.00527 ];
U235_FISS                 (idx, [1:   4]) = [  3.73516E-03 0.03364  1.02206E-02 0.03317 ];
U238_FISS                 (idx, [1:   4]) = [  5.12266E-02 0.00930  1.40182E-01 0.00718 ];
PU239_FISS                (idx, [1:   4]) = [  2.33516E-01 0.00458  6.39134E-01 0.00234 ];
PU240_FISS                (idx, [1:   4]) = [  2.53276E-02 0.01292  6.93169E-02 0.01205 ];
PU241_FISS                (idx, [1:   4]) = [  3.77360E-02 0.01254  1.03306E-01 0.01277 ];
U235_CAPT                 (idx, [1:   4]) = [  1.18272E-03 0.05096  1.91598E-03 0.05096 ];
U238_CAPT                 (idx, [1:   4]) = [  3.47704E-01 0.00353  5.63323E-01 0.00205 ];
PU239_CAPT                (idx, [1:   4]) = [  6.84509E-02 0.00743  1.10911E-01 0.00768 ];
PU240_CAPT                (idx, [1:   4]) = [  3.79943E-02 0.01155  6.15606E-02 0.01159 ];
PU241_CAPT                (idx, [1:   4]) = [  6.94947E-03 0.03446  1.12592E-02 0.03441 ];

% Neutron balance (particles/weight):

BALA_SRC_NEUTRON_SRC        (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_SRC_NEUTRON_FISS       (idx, [1:  2])  = [ 199902 2.00000E+05 ];
BALA_SRC_NEUTRON_NXN        (idx, [1:  2])  = [ 0 4.26541E+02 ];
BALA_SRC_NEUTRON_VR         (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_SRC_NEUTRON_TOT        (idx, [1:  2])  = [ 199902 2.00427E+05 ];

BALA_LOSS_NEUTRON_CAPT       (idx, [1:  2])  = [ 123365 1.23719E+05 ];
BALA_LOSS_NEUTRON_FISS       (idx, [1:  2])  = [ 73069 7.32326E+04 ];
BALA_LOSS_NEUTRON_LEAK       (idx, [1:  2])  = [ 3468 3.47478E+03 ];
BALA_LOSS_NEUTRON_CUT        (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_LOSS_NEUTRON_TOT        (idx, [1:  2])  = [ 199902 2.00427E+05 ];

BALA_NEUTRON_DIFF            (idx, [1:  2])  = [ 0 5.23869E-10 ];

% Normalized total reaction rates (neutrons):

TOT_POWER                 (idx, [1:   2]) = [  1.21743E-11 0.00129 ];
TOT_POWDENS               (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_GENRATE               (idx, [1:   2]) = [  1.06776E+00 0.00132 ];
TOT_FISSRATE              (idx, [1:   2]) = [  3.65135E-01 0.00129 ];
TOT_CAPTRATE              (idx, [1:   2]) = [  6.17528E-01 0.00088 ];
TOT_ABSRATE               (idx, [1:   2]) = [  9.82664E-01 0.00038 ];
TOT_SRCRATE               (idx, [1:   2]) = [  9.97797E-01 0.00218 ];
TOT_FLUX                  (idx, [1:   2]) = [  2.19206E+02 0.00191 ];
TOT_PHOTON_PRODRATE       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
TOT_LEAKRATE              (idx, [1:   2]) = [  1.73361E-02 0.02132 ];
ALBEDO_LEAKRATE           (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_LOSSRATE              (idx, [1:   2]) = [  1.00000E+00 0.0E+00 ];
TOT_CUTRATE               (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_RR                    (idx, [1:   2]) = [  6.39881E+01 0.00167 ];
INI_FMASS                 (idx, 1)        =  0.00000E+00 ;
TOT_FMASS                 (idx, 1)        =  0.00000E+00 ;

% Fission neutron and energy production:

NUBAR                     (idx, [1:   2]) = [  2.92428E+00 5.0E-05 ];
FISSE                     (idx, [1:   2]) = [  2.08104E+02 2.6E-06 ];

% Criticality eigenvalues:

ANA_KEFF                  (idx, [1:   6]) = [  1.06973E+00 0.00310  1.06723E+00 0.00314  3.40667E-03 0.06495 ];
IMP_KEFF                  (idx, [1:   2]) = [  1.07008E+00 0.00134 ];
COL_KEFF                  (idx, [1:   2]) = [  1.07018E+00 0.00172 ];
ABS_KEFF                  (idx, [1:   2]) = [  1.07008E+00 0.00134 ];
ABS_KINF                  (idx, [1:   2]) = [  1.08900E+00 0.00131 ];
GEOM_ALBEDO               (idx, [1:   6]) = [  1.00000E+00 0.0E+00  1.00000E+00 0.0E+00  1.00000E+00 0.0E+00 ];

% ALF (Average lethargy of neutrons causing fission):
% Based on E0 = 2.000000E+01 MeV

ANA_ALF                   (idx, [1:   2]) = [  5.06075E+00 0.00223 ];
IMP_ALF                   (idx, [1:   2]) = [  5.04292E+00 0.00138 ];

% EALF (Energy corresponding to average lethargy of neutrons causing fission):

ANA_EALF                  (idx, [1:   2]) = [  1.26970E-01 0.01130 ];
IMP_EALF                  (idx, [1:   2]) = [  1.29157E-01 0.00698 ];

% AFGE (Average energy of neutrons causing fission):

ANA_AFGE                  (idx, [1:   2]) = [  8.36123E-01 0.00719 ];
IMP_AFGE                  (idx, [1:   2]) = [  8.37650E-01 0.00291 ];

% Forward-weighted delayed neutron parameters:

FWD_ANA_BETA_ZERO         (idx, [1:  14]) = [  4.02669E-03 0.03638  9.80865E-05 0.23272  7.84770E-04 0.07117  5.43438E-04 0.09340  1.70615E-03 0.06027  7.39310E-04 0.09000  1.54933E-04 0.16215 ];
FWD_ANA_LAMBDA            (idx, [1:  14]) = [  7.28481E-01 0.07831  7.66109E-03 0.18753  3.00965E-02 0.00081  1.12140E-01 0.00404  3.26537E-01 0.00221  1.22812E+00 0.01696  7.15920E+00 0.12273 ];

% Beta-eff using Meulekamp's method:

ADJ_MEULEKAMP_BETA_EFF    (idx, [1:  14]) = [  3.33630E-03 0.04979  7.66053E-05 0.33098  6.68455E-04 0.10137  3.96307E-04 0.11909  1.43395E-03 0.07902  6.22166E-04 0.09855  1.38824E-04 0.19062 ];
ADJ_MEULEKAMP_LAMBDA      (idx, [1:  14]) = [  7.69352E-01 0.07745  1.27929E-02 0.00941  3.00746E-02 0.00069  1.11956E-01 0.00455  3.26929E-01 0.00231  1.23022E+00 0.01741  9.07543E+00 0.05187 ];

% Adjoint weighted time constants using Nauchi's method:

ADJ_NAUCHI_GEN_TIME       (idx, [1:   6]) = [  4.46217E-07 0.01580  4.45778E-07 0.01581  5.76630E-07 0.13959 ];
ADJ_NAUCHI_LIFETIME       (idx, [1:   6]) = [  4.77254E-07 0.01552  4.76778E-07 0.01549  6.18537E-07 0.14064 ];
ADJ_NAUCHI_BETA_EFF       (idx, [1:  14]) = [  3.13722E-03 0.07031  3.96627E-05 0.55486  6.25064E-04 0.16390  5.08704E-04 0.14372  1.22801E-03 0.11629  6.36387E-04 0.17027  9.93954E-05 0.31651 ];
ADJ_NAUCHI_LAMBDA         (idx, [1:  14]) = [  6.91453E-01 0.15752  1.27637E-02 0.02214  3.00814E-02 0.00142  1.11740E-01 0.00673  3.29314E-01 0.00542  1.23403E+00 0.02768  8.05235E+00 0.16631 ];

% Adjoint weighted time constants using IFP:

ADJ_IFP_GEN_TIME          (idx, [1:   6]) = [  3.01209E-07 0.13879  3.00077E-07 0.13885  9.72732E-07 0.75229 ];
ADJ_IFP_LIFETIME          (idx, [1:   6]) = [  3.21983E-07 0.13841  3.20796E-07 0.13851  1.02484E-06 0.75009 ];
ADJ_IFP_IMP_BETA_EFF      (idx, [1:  14]) = [  3.17307E-03 0.31453  2.39254E-05 1.00000  9.21055E-05 0.75351  7.69157E-04 0.71038  1.70803E-03 0.31854  5.28709E-04 0.91439  5.11432E-05 1.00000 ];
ADJ_IFP_IMP_LAMBDA        (idx, [1:  14]) = [  7.67050E-01 0.56534  1.24942E-02 0.0E+00  3.02373E-02 0.00539  1.12015E-01 0.02050  3.25816E-01 0.01175  1.18835E+00 0.10963  9.97903E+00 0.0E+00 ];
ADJ_IFP_ANA_BETA_EFF      (idx, [1:  14]) = [  3.17946E-03 0.30417  2.89324E-05 1.00000  1.00550E-04 0.76026  7.82307E-04 0.72559  1.71915E-03 0.30839  4.94143E-04 0.88183  5.43747E-05 1.00000 ];
ADJ_IFP_ANA_LAMBDA        (idx, [1:  14]) = [  7.32415E-01 0.54371  1.24942E-02 0.0E+00  3.02373E-02 0.00539  1.11846E-01 0.02123  3.25609E-01 0.01180  1.19121E+00 0.10697  9.97903E+00 0.0E+00 ];
ADJ_IFP_ROSSI_ALPHA       (idx, [1:   2]) = [ -1.03160E+04 0.28476 ];

% Adjoint weighted time constants using perturbation technique:

ADJ_PERT_GEN_TIME         (idx, [1:   2]) = [  4.33587E-07 0.00498 ];
ADJ_PERT_LIFETIME         (idx, [1:   2]) = [  4.63757E-07 0.00445 ];
ADJ_PERT_BETA_EFF         (idx, [1:   2]) = [  3.14624E-03 0.02720 ];
ADJ_PERT_ROSSI_ALPHA      (idx, [1:   2]) = [ -7.25440E+03 0.02634 ];

% Inverse neutron speed :

ANA_INV_SPD               (idx, [1:   2]) = [  1.28768E-08 0.00809 ];

% Analog slowing-down and thermal neutron lifetime (total/prompt/delayed):

ANA_SLOW_TIME             (idx, [1:   6]) = [  9.63106E-05 0.02119  9.63320E-05 0.02144  1.83472E-05 0.46737 ];
ANA_THERM_TIME            (idx, [1:   6]) = [  3.62853E-05 0.05062  3.63239E-05 0.05154  5.35851E-06 0.63734 ];
ANA_THERM_FRAC            (idx, [1:   6]) = [  3.33662E-03 0.04131  3.32959E-03 0.04163  5.80911E-03 0.46147 ];
ANA_DELAYED_EMTIME        (idx, [1:   2]) = [  1.16086E+01 0.07879 ];
ANA_MEAN_NCOL             (idx, [1:   4]) = [  6.40018E+01 0.00265  3.52798E+01 0.00493 ];

% Group constant generation:

GC_UNIVERSE_NAME          (idx, [1:  1])  = '0' ;

% Micro- and macro-group structures:

MICRO_NG                  (idx, 1)        = 70 ;
MICRO_E                   (idx, [1:  71]) = [  1.00000E-11  5.00000E-09  1.00000E-08  1.50000E-08  2.00000E-08  2.50000E-08  3.00000E-08  3.50000E-08  4.20000E-08  5.00000E-08  5.80000E-08  6.70000E-08  8.00000E-08  1.00000E-07  1.40000E-07  1.80000E-07  2.20000E-07  2.50000E-07  2.80000E-07  3.00000E-07  3.20000E-07  3.50000E-07  4.00000E-07  5.00000E-07  6.25000E-07  7.80000E-07  8.50000E-07  9.10000E-07  9.50000E-07  9.72000E-07  9.96000E-07  1.02000E-06  1.04500E-06  1.07100E-06  1.09700E-06  1.12300E-06  1.15000E-06  1.30000E-06  1.50000E-06  1.85500E-06  2.10000E-06  2.60000E-06  3.30000E-06  4.00000E-06  9.87700E-06  1.59680E-05  2.77000E-05  4.80520E-05  7.55014E-05  1.48728E-04  3.67262E-04  9.06898E-04  1.42510E-03  2.23945E-03  3.51910E-03  5.50000E-03  9.11800E-03  1.50300E-02  2.47800E-02  4.08500E-02  6.74300E-02  1.11000E-01  1.83000E-01  3.02500E-01  5.00000E-01  8.21000E-01  1.35300E+00  2.23100E+00  3.67900E+00  6.06550E+00  2.00000E+01 ];

MACRO_NG                  (idx, 1)        = 2 ;
MACRO_E                   (idx, [1:   3]) = [  1.00000E+37  6.25000E-07  0.00000E+00 ];

% Micro-group spectrum:

INF_MICRO_FLX             (idx, [1: 140]) = [  8.39138E+04 0.0E+00  3.56093E+05 0.0E+00  8.74070E+05 0.0E+00  1.24939E+06 0.0E+00  1.59882E+06 0.0E+00  3.33771E+06 0.0E+00  3.36885E+06 0.0E+00  4.18479E+06 0.0E+00  4.65450E+06 0.0E+00  4.33794E+06 0.0E+00  3.57529E+06 0.0E+00  2.69674E+06 0.0E+00  3.51100E+06 0.0E+00  2.18769E+06 0.0E+00  1.23227E+06 0.0E+00  9.84975E+05 0.0E+00  3.21045E+05 0.0E+00  9.49061E+05 0.0E+00  8.27938E+05 0.0E+00  1.10620E+06 0.0E+00  7.26922E+05 0.0E+00  4.29753E+05 0.0E+00  2.47127E+05 0.0E+00  2.55230E+05 0.0E+00  2.22805E+05 0.0E+00  1.63573E+05 0.0E+00  2.34017E+05 0.0E+00  3.75824E+04 0.0E+00  4.08273E+04 0.0E+00  3.07321E+04 0.0E+00  1.57241E+04 0.0E+00  2.36946E+04 0.0E+00  1.31103E+04 0.0E+00  9.84616E+03 0.0E+00  1.72681E+03 0.0E+00  1.69558E+03 0.0E+00  1.72295E+03 0.0E+00  1.79185E+03 0.0E+00  1.75143E+03 0.0E+00  1.59415E+03 0.0E+00  1.64659E+03 0.0E+00  1.34769E+03 0.0E+00  2.54278E+03 0.0E+00  3.95733E+03 0.0E+00  4.47699E+03 0.0E+00  9.12777E+03 0.0E+00  6.72430E+03 0.0E+00  4.57859E+03 0.0E+00  1.91044E+03 0.0E+00  1.09712E+03 0.0E+00  5.92929E+02 0.0E+00  5.97981E+02 0.0E+00  7.94749E+02 0.0E+00  6.99193E+02 0.0E+00  7.32504E+02 0.0E+00  5.48517E+02 0.0E+00  3.28555E+02 0.0E+00  8.37563E+01 0.0E+00  2.56081E+01 0.0E+00  1.58026E+01 0.0E+00  1.69850E+01 0.0E+00  5.52748E+00 0.0E+00  1.36775E+01 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Integral parameters:

INF_KINF                  (idx, [1:   2]) = [  1.08935E+00 0.0E+00 ];

% Flux spectra in infinite geometry:

INF_FLX                   (idx, [1:   4]) = [  2.19129E+02 0.0E+00  9.36244E-02 0.0E+00 ];
INF_FISS_FLX              (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Reaction cross sections:

INF_TOT                   (idx, [1:   4]) = [  2.91820E-01 0.0E+00  5.05434E-01 0.0E+00 ];
INF_CAPT                  (idx, [1:   4]) = [  2.80560E-03 0.0E+00  3.00185E-02 0.0E+00 ];
INF_ABS                   (idx, [1:   4]) = [  4.47182E-03 0.0E+00  3.04227E-02 0.0E+00 ];
INF_FISS                  (idx, [1:   4]) = [  1.66623E-03 0.0E+00  4.04156E-04 0.0E+00 ];
INF_NSF                   (idx, [1:   4]) = [  4.87251E-03 0.0E+00  1.15932E-03 0.0E+00 ];
INF_NUBAR                 (idx, [1:   4]) = [  2.92428E+00 0.0E+00  2.86850E+00 0.0E+00 ];
INF_KAPPA                 (idx, [1:   4]) = [  2.08104E+02 0.0E+00  2.07989E+02 0.0E+00 ];
INF_INVV                  (idx, [1:   4]) = [  1.23824E-08 0.0E+00  1.17600E-06 0.0E+00 ];

% Total scattering cross sections:

INF_SCATT0                (idx, [1:   4]) = [  2.87351E-01 0.0E+00  4.73245E-01 0.0E+00 ];
INF_SCATT1                (idx, [1:   4]) = [  1.97082E-02 0.0E+00  4.96613E-03 0.0E+00 ];
INF_SCATT2                (idx, [1:   4]) = [  7.61406E-03 0.0E+00 -6.75388E-03 0.0E+00 ];
INF_SCATT3                (idx, [1:   4]) = [  2.46828E-03 0.0E+00 -5.25357E-04 0.0E+00 ];
INF_SCATT4                (idx, [1:   4]) = [  1.28348E-03 0.0E+00  3.84089E-04 0.0E+00 ];
INF_SCATT5                (idx, [1:   4]) = [  4.58986E-04 0.0E+00  1.20194E-04 0.0E+00 ];
INF_SCATT6                (idx, [1:   4]) = [  2.20362E-04 0.0E+00  6.24382E-04 0.0E+00 ];
INF_SCATT7                (idx, [1:   4]) = [  1.12009E-04 0.0E+00  1.50861E-04 0.0E+00 ];

% Total scattering production cross sections:

INF_SCATTP0               (idx, [1:   4]) = [  2.87360E-01 0.0E+00  4.73245E-01 0.0E+00 ];
INF_SCATTP1               (idx, [1:   4]) = [  1.97083E-02 0.0E+00  4.96613E-03 0.0E+00 ];
INF_SCATTP2               (idx, [1:   4]) = [  7.61412E-03 0.0E+00 -6.75388E-03 0.0E+00 ];
INF_SCATTP3               (idx, [1:   4]) = [  2.46829E-03 0.0E+00 -5.25357E-04 0.0E+00 ];
INF_SCATTP4               (idx, [1:   4]) = [  1.28367E-03 0.0E+00  3.84089E-04 0.0E+00 ];
INF_SCATTP5               (idx, [1:   4]) = [  4.59171E-04 0.0E+00  1.20194E-04 0.0E+00 ];
INF_SCATTP6               (idx, [1:   4]) = [  2.20511E-04 0.0E+00  6.24382E-04 0.0E+00 ];
INF_SCATTP7               (idx, [1:   4]) = [  1.11912E-04 0.0E+00  1.50861E-04 0.0E+00 ];

% Diffusion parameters:

INF_TRANSPXS              (idx, [1:   4]) = [  2.34788E-01 0.0E+00  4.99431E-01 0.0E+00 ];
INF_DIFFCOEF              (idx, [1:   4]) = [  1.41972E+00 0.0E+00  6.67426E-01 0.0E+00 ];

% Reduced absoption and removal:

INF_RABSXS                (idx, [1:   4]) = [  4.46211E-03 0.0E+00  3.04227E-02 0.0E+00 ];
INF_REMXS                 (idx, [1:   4]) = [  4.49219E-03 0.0E+00  5.34972E-02 0.0E+00 ];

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

INF_S0                    (idx, [1:   8]) = [  2.87328E-01 0.0E+00  2.29270E-05 0.0E+00  2.13083E-02 0.0E+00  4.51937E-01 0.0E+00 ];
INF_S1                    (idx, [1:   8]) = [  1.97138E-02 0.0E+00 -5.52620E-06 0.0E+00 -3.18972E-03 0.0E+00  8.15585E-03 0.0E+00 ];
INF_S2                    (idx, [1:   8]) = [  7.61469E-03 0.0E+00 -6.28507E-07 0.0E+00 -1.02608E-03 0.0E+00 -5.72779E-03 0.0E+00 ];
INF_S3                    (idx, [1:   8]) = [  2.46843E-03 0.0E+00 -1.49205E-07 0.0E+00 -2.37391E-04 0.0E+00 -2.87966E-04 0.0E+00 ];
INF_S4                    (idx, [1:   8]) = [  1.28340E-03 0.0E+00  8.12437E-08 0.0E+00 -3.17610E-04 0.0E+00  7.01698E-04 0.0E+00 ];
INF_S5                    (idx, [1:   8]) = [  4.59172E-04 0.0E+00 -1.86238E-07 0.0E+00 -3.85348E-04 0.0E+00  5.05542E-04 0.0E+00 ];
INF_S6                    (idx, [1:   8]) = [  2.20228E-04 0.0E+00  1.33975E-07 0.0E+00  1.23307E-04 0.0E+00  5.01075E-04 0.0E+00 ];
INF_S7                    (idx, [1:   8]) = [  1.12175E-04 0.0E+00 -1.65948E-07 0.0E+00 -9.15624E-05 0.0E+00  2.42423E-04 0.0E+00 ];

% Scattering production matrixes:

INF_SP0                   (idx, [1:   8]) = [  2.87338E-01 0.0E+00  2.29270E-05 0.0E+00  2.13083E-02 0.0E+00  4.51937E-01 0.0E+00 ];
INF_SP1                   (idx, [1:   8]) = [  1.97138E-02 0.0E+00 -5.52620E-06 0.0E+00 -3.18972E-03 0.0E+00  8.15585E-03 0.0E+00 ];
INF_SP2                   (idx, [1:   8]) = [  7.61475E-03 0.0E+00 -6.28507E-07 0.0E+00 -1.02608E-03 0.0E+00 -5.72779E-03 0.0E+00 ];
INF_SP3                   (idx, [1:   8]) = [  2.46844E-03 0.0E+00 -1.49205E-07 0.0E+00 -2.37391E-04 0.0E+00 -2.87966E-04 0.0E+00 ];
INF_SP4                   (idx, [1:   8]) = [  1.28359E-03 0.0E+00  8.12437E-08 0.0E+00 -3.17610E-04 0.0E+00  7.01698E-04 0.0E+00 ];
INF_SP5                   (idx, [1:   8]) = [  4.59358E-04 0.0E+00 -1.86238E-07 0.0E+00 -3.85348E-04 0.0E+00  5.05542E-04 0.0E+00 ];
INF_SP6                   (idx, [1:   8]) = [  2.20377E-04 0.0E+00  1.33975E-07 0.0E+00  1.23307E-04 0.0E+00  5.01075E-04 0.0E+00 ];
INF_SP7                   (idx, [1:   8]) = [  1.12078E-04 0.0E+00 -1.65948E-07 0.0E+00 -9.15624E-05 0.0E+00  2.42423E-04 0.0E+00 ];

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

CMM_TRANSPXS              (idx, [1:   4]) = [  2.23461E-01 0.0E+00 -5.24691E-01 0.0E+00 ];
CMM_TRANSPXS_X            (idx, [1:   4]) = [  2.10279E-01 0.0E+00 -1.11021E+00 0.0E+00 ];
CMM_TRANSPXS_Y            (idx, [1:   4]) = [  2.09698E-01 0.0E+00 -2.67072E+00 0.0E+00 ];
CMM_TRANSPXS_Z            (idx, [1:   4]) = [  2.56357E-01 0.0E+00 -2.25099E-01 0.0E+00 ];
CMM_DIFFCOEF              (idx, [1:   4]) = [  1.49168E+00 0.0E+00 -6.35294E-01 0.0E+00 ];
CMM_DIFFCOEF_X            (idx, [1:   4]) = [  1.58519E+00 0.0E+00 -3.00243E-01 0.0E+00 ];
CMM_DIFFCOEF_Y            (idx, [1:   4]) = [  1.58958E+00 0.0E+00 -1.24810E-01 0.0E+00 ];
CMM_DIFFCOEF_Z            (idx, [1:   4]) = [  1.30027E+00 0.0E+00 -1.48083E+00 0.0E+00 ];

% Delayed neutron parameters (Meulekamp method):

BETA_EFF                  (idx, [1:  14]) = [  3.33630E-03 0.04979  7.66053E-05 0.33098  6.68455E-04 0.10137  3.96307E-04 0.11909  1.43395E-03 0.07902  6.22166E-04 0.09855  1.38824E-04 0.19062 ];
LAMBDA                    (idx, [1:  14]) = [  7.69352E-01 0.07745  1.27929E-02 0.00941  3.00746E-02 0.00069  1.11956E-01 0.00455  3.26929E-01 0.00231  1.23022E+00 0.01741  9.07543E+00 0.05187 ];

