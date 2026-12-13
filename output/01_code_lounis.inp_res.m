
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
START_DATE                (idx, [1: 24])  = 'Sun Dec 13 23:27:59 2026' ;
COMPLETE_DATE             (idx, [1: 24])  = 'Sun Dec 13 23:28:37 2026' ;

% Run parameters:

POP                       (idx, 1)        = 10000 ;
CYCLES                    (idx, 1)        = 20 ;
SKIP                      (idx, 1)        = 10 ;
BATCH_INTERVAL            (idx, 1)        = 1 ;
SRC_NORM_MODE             (idx, 1)        = 2 ;
SEED                      (idx, 1)        = 1797200879 ;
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

MIN_MACROXS               (idx, [1:   4]) = [  5.00000E-02 3.8E-09  0.00000E+00 0.0E+00 ];
DT_THRESH                 (idx, [1:  2])  = [  9.00000E-01  9.00000E-01 ];
ST_FRAC                   (idx, [1:   4]) = [  2.24671E-03 0.00870  0.00000E+00 0.0E+00 ];
DT_FRAC                   (idx, [1:   4]) = [  9.97753E-01 2.0E-05  0.00000E+00 0.0E+00 ];
DT_EFF                    (idx, [1:   4]) = [  6.53615E-01 0.00117  0.00000E+00 0.0E+00 ];
REA_SAMPLING_EFF          (idx, [1:   4]) = [  1.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
REA_SAMPLING_FAIL         (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
TOT_COL_EFF               (idx, [1:   4]) = [  6.54365E-01 0.00116  0.00000E+00 0.0E+00 ];
AVG_TRACKING_LOOPS        (idx, [1:   8]) = [  2.47723E+00 0.00090  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
AVG_TRACKS                (idx, [1:   4]) = [  6.44022E+01 0.00179  0.00000E+00 0.0E+00 ];
AVG_REAL_COL              (idx, [1:   4]) = [  6.43854E+01 0.00179  0.00000E+00 0.0E+00 ];
AVG_VIRT_COL              (idx, [1:   4]) = [  3.40111E+01 0.00390  0.00000E+00 0.0E+00 ];
AVG_SURF_CROSS            (idx, [1:   4]) = [  2.44056E-02 0.01152  0.00000E+00 0.0E+00 ];
LOST_PARTICLES            (idx, 1)        = 0 ;

% Run statistics:

CYCLE_IDX                 (idx, 1)        = 20 ;
SOURCE_POPULATION         (idx, 1)        = 199983 ;
MEAN_POP_SIZE             (idx, [1:  2])  = [  9.99915E+03 0.00539 ];
MEAN_POP_WGT              (idx, [1:  2])  = [  9.99915E+03 0.00539 ];
SIMULATION_COMPLETED      (idx, 1)        = 1 ;

% Running times:

TOT_CPU_TIME              (idx, 1)        =  6.32137E-01 ;
RUNNING_TIME              (idx, 1)        =  6.33200E-01 ;
INIT_TIME                 (idx, [1:  2])  = [  3.21833E-02  3.21833E-02 ];
PROCESS_TIME              (idx, [1:  2])  = [  5.10000E-03  5.10000E-03 ];
TRANSPORT_CYCLE_TIME      (idx, [1:  3])  = [  5.95917E-01  5.95917E-01  0.00000E+00 ];
MPI_OVERHEAD_TIME         (idx, [1:  2])  = [  0.00000E+00  0.00000E+00 ];
ESTIMATED_RUNNING_TIME    (idx, [1:  2])  = [  6.33183E-01  0.00000E+00 ];
CPU_USAGE                 (idx, 1)        = 0.99832 ;
TRANSPORT_CPU_USAGE       (idx, [1:   2]) = [  9.98193E-01 0.00031 ];
OMP_PARALLEL_FRAC         (idx, 1)        =  9.45831E-01 ;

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

NORM_COEF                 (idx, [1:   4]) = [  9.96233E-05 0.00218  0.00000E+00 0.0E+00 ];

% Analog reaction rate estimators:

CONVERSION_RATIO          (idx, [1:   2]) = [  1.11780E+00 0.00532 ];
U235_FISS                 (idx, [1:   4]) = [  4.00261E-03 0.03915  1.10464E-02 0.03869 ];
U238_FISS                 (idx, [1:   4]) = [  5.13150E-02 0.00779  1.41657E-01 0.00652 ];
PU239_FISS                (idx, [1:   4]) = [  2.31617E-01 0.00476  6.39405E-01 0.00274 ];
PU240_FISS                (idx, [1:   4]) = [  2.50510E-02 0.01742  6.91386E-02 0.01612 ];
PU241_FISS                (idx, [1:   4]) = [  3.68778E-02 0.01370  1.01794E-01 0.01268 ];
U235_CAPT                 (idx, [1:   4]) = [  1.15486E-03 0.05994  1.86411E-03 0.06014 ];
U238_CAPT                 (idx, [1:   4]) = [  3.47712E-01 0.00349  5.61275E-01 0.00236 ];
PU239_CAPT                (idx, [1:   4]) = [  6.82388E-02 0.00716  1.10166E-01 0.00771 ];
PU240_CAPT                (idx, [1:   4]) = [  3.74634E-02 0.01192  6.04777E-02 0.01191 ];
PU241_CAPT                (idx, [1:   4]) = [  7.02020E-03 0.02819  1.13296E-02 0.02762 ];

% Neutron balance (particles/weight):

BALA_SRC_NEUTRON_SRC        (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_SRC_NEUTRON_FISS       (idx, [1:  2])  = [ 199983 2.00000E+05 ];
BALA_SRC_NEUTRON_NXN        (idx, [1:  2])  = [ 0 4.63331E+02 ];
BALA_SRC_NEUTRON_VR         (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_SRC_NEUTRON_TOT        (idx, [1:  2])  = [ 199983 2.00463E+05 ];

BALA_LOSS_NEUTRON_CAPT       (idx, [1:  2])  = [ 124038 1.24373E+05 ];
BALA_LOSS_NEUTRON_FISS       (idx, [1:  2])  = [ 72585 7.27227E+04 ];
BALA_LOSS_NEUTRON_LEAK       (idx, [1:  2])  = [ 3360 3.36812E+03 ];
BALA_LOSS_NEUTRON_CUT        (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_LOSS_NEUTRON_TOT        (idx, [1:  2])  = [ 199983 2.00463E+05 ];

BALA_NEUTRON_DIFF            (idx, [1:  2])  = [ 0 3.02680E-09 ];

% Normalized total reaction rates (neutrons):

TOT_POWER                 (idx, [1:   2]) = [  1.21220E-11 0.00093 ];
TOT_POWDENS               (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_GENRATE               (idx, [1:   2]) = [  1.06316E+00 0.00095 ];
TOT_FISSRATE              (idx, [1:   2]) = [  3.63565E-01 0.00093 ];
TOT_CAPTRATE              (idx, [1:   2]) = [  6.19658E-01 0.00065 ];
TOT_ABSRATE               (idx, [1:   2]) = [  9.83223E-01 0.00020 ];
TOT_SRCRATE               (idx, [1:   2]) = [  9.96233E-01 0.00218 ];
TOT_FLUX                  (idx, [1:   2]) = [  2.18605E+02 0.00257 ];
TOT_PHOTON_PRODRATE       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
TOT_LEAKRATE              (idx, [1:   2]) = [  1.67769E-02 0.01147 ];
ALBEDO_LEAKRATE           (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_LOSSRATE              (idx, [1:   2]) = [  1.00000E+00 0.0E+00 ];
TOT_CUTRATE               (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_RR                    (idx, [1:   2]) = [  6.42834E+01 0.00208 ];
INI_FMASS                 (idx, 1)        =  0.00000E+00 ;
TOT_FMASS                 (idx, 1)        =  0.00000E+00 ;

% Fission neutron and energy production:

NUBAR                     (idx, [1:   2]) = [  2.92426E+00 6.4E-05 ];
FISSE                     (idx, [1:   2]) = [  2.08105E+02 2.5E-06 ];

% Criticality eigenvalues:

ANA_KEFF                  (idx, [1:   6]) = [  1.06258E+00 0.00333  1.05951E+00 0.00344  3.39280E-03 0.07038 ];
IMP_KEFF                  (idx, [1:   2]) = [  1.06541E+00 0.00096 ];
COL_KEFF                  (idx, [1:   2]) = [  1.06725E+00 0.00187 ];
ABS_KEFF                  (idx, [1:   2]) = [  1.06541E+00 0.00096 ];
ABS_KINF                  (idx, [1:   2]) = [  1.08363E+00 0.00100 ];
GEOM_ALBEDO               (idx, [1:   6]) = [  1.00000E+00 0.0E+00  1.00000E+00 0.0E+00  1.00000E+00 0.0E+00 ];

% ALF (Average lethargy of neutrons causing fission):
% Based on E0 = 2.000000E+01 MeV

ANA_ALF                   (idx, [1:   2]) = [  5.04273E+00 0.00186 ];
IMP_ALF                   (idx, [1:   2]) = [  5.04318E+00 0.00136 ];

% EALF (Energy corresponding to average lethargy of neutrons causing fission):

ANA_EALF                  (idx, [1:   2]) = [  1.29229E-01 0.00938 ];
IMP_EALF                  (idx, [1:   2]) = [  1.29122E-01 0.00691 ];

% AFGE (Average energy of neutrons causing fission):

ANA_AFGE                  (idx, [1:   2]) = [  8.39201E-01 0.00645 ];
IMP_AFGE                  (idx, [1:   2]) = [  8.36157E-01 0.00291 ];

% Forward-weighted delayed neutron parameters:

FWD_ANA_BETA_ZERO         (idx, [1:  14]) = [  4.04270E-03 0.04311  5.61148E-05 0.25329  6.80490E-04 0.07993  5.39949E-04 0.10967  1.80895E-03 0.06033  7.79131E-04 0.06921  1.78069E-04 0.17016 ];
FWD_ANA_LAMBDA            (idx, [1:  14]) = [  7.81088E-01 0.09529  6.39705E-03 0.22964  3.00820E-02 0.00057  1.11772E-01 0.00389  3.28548E-01 0.00195  1.24269E+00 0.01115  6.51956E+00 0.12582 ];

% Beta-eff using Meulekamp's method:

ADJ_MEULEKAMP_BETA_EFF    (idx, [1:  14]) = [  3.80492E-03 0.05035  4.42672E-05 0.32517  6.41516E-04 0.11016  5.93417E-04 0.12007  1.63367E-03 0.07654  6.98308E-04 0.11533  1.93749E-04 0.31463 ];
ADJ_MEULEKAMP_LAMBDA      (idx, [1:  14]) = [  8.03060E-01 0.15454  1.28370E-02 0.01180  3.00759E-02 0.00075  1.11315E-01 0.00408  3.28867E-01 0.00292  1.25691E+00 0.01311  7.35354E+00 0.08924 ];

% Adjoint weighted time constants using Nauchi's method:

ADJ_NAUCHI_GEN_TIME       (idx, [1:   6]) = [  4.56604E-07 0.01747  4.55624E-07 0.01794  7.34681E-07 0.12690 ];
ADJ_NAUCHI_LIFETIME       (idx, [1:   6]) = [  4.85274E-07 0.01859  4.84241E-07 0.01907  7.78265E-07 0.12556 ];
ADJ_NAUCHI_BETA_EFF       (idx, [1:  14]) = [  3.31113E-03 0.06261  0.00000E+00 0.0E+00  5.20843E-04 0.16210  3.88389E-04 0.19064  1.43889E-03 0.10249  7.17763E-04 0.12382  2.45244E-04 0.23942 ];
ADJ_NAUCHI_LAMBDA         (idx, [1:  14]) = [  1.07503E+00 0.14648  0.00000E+00 0.0E+00  3.00587E-02 0.00095  1.12449E-01 0.00885  3.27822E-01 0.00475  1.28861E+00 0.01482  8.22043E+00 0.10556 ];

% Adjoint weighted time constants using IFP:

ADJ_IFP_GEN_TIME          (idx, [1:   6]) = [  3.05652E-07 0.13594  3.03183E-07 0.13573  5.95081E-07 0.46204 ];
ADJ_IFP_LIFETIME          (idx, [1:   6]) = [  3.25245E-07 0.13625  3.22628E-07 0.13605  6.31422E-07 0.46116 ];
ADJ_IFP_IMP_BETA_EFF      (idx, [1:  14]) = [  3.30713E-03 0.18246  7.08119E-05 1.00000  5.20437E-04 0.58352  3.58858E-04 0.59293  1.44933E-03 0.33088  8.23375E-04 0.54483  8.43195E-05 0.80642 ];
ADJ_IFP_IMP_LAMBDA        (idx, [1:  14]) = [  7.99278E-01 0.32993  1.33290E-02 0.0E+00  3.00016E-02 0.00183  1.10083E-01 0.02659  3.27375E-01 0.01788  1.05177E+00 0.11032  9.97903E+00 0.0E+00 ];
ADJ_IFP_ANA_BETA_EFF      (idx, [1:  14]) = [  3.28278E-03 0.18016  8.55676E-05 1.00000  5.01629E-04 0.57833  3.72854E-04 0.61021  1.47973E-03 0.32418  7.11250E-04 0.52637  1.31747E-04 0.75115 ];
ADJ_IFP_ANA_LAMBDA        (idx, [1:  14]) = [  9.29671E-01 0.37705  1.33290E-02 0.0E+00  2.99927E-02 0.00153  1.10083E-01 0.02659  3.27277E-01 0.01797  1.05177E+00 0.11032  9.97903E+00 0.0E+00 ];
ADJ_IFP_ROSSI_ALPHA       (idx, [1:   2]) = [ -1.09394E+04 0.12825 ];

% Adjoint weighted time constants using perturbation technique:

ADJ_PERT_GEN_TIME         (idx, [1:   2]) = [  4.50887E-07 0.00896 ];
ADJ_PERT_LIFETIME         (idx, [1:   2]) = [  4.79013E-07 0.00843 ];
ADJ_PERT_BETA_EFF         (idx, [1:   2]) = [  3.63234E-03 0.04402 ];
ADJ_PERT_ROSSI_ALPHA      (idx, [1:   2]) = [ -8.08673E+03 0.04629 ];

% Inverse neutron speed :

ANA_INV_SPD               (idx, [1:   2]) = [  1.31231E-08 0.00866 ];

% Analog slowing-down and thermal neutron lifetime (total/prompt/delayed):

ANA_SLOW_TIME             (idx, [1:   6]) = [  9.65084E-05 0.02355  9.65095E-05 0.02355  4.13705E-06 1.00000 ];
ANA_THERM_TIME            (idx, [1:   6]) = [  3.85981E-05 0.05157  3.86129E-05 0.05155  1.36634E-06 1.00000 ];
ANA_THERM_FRAC            (idx, [1:   6]) = [  3.86293E-03 0.03898  3.87385E-03 0.03907  1.12614E-03 1.00000 ];
ANA_DELAYED_EMTIME        (idx, [1:   2]) = [  9.86129E+00 0.07635 ];
ANA_MEAN_NCOL             (idx, [1:   4]) = [  6.43854E+01 0.00179  3.50144E+01 0.00393 ];

% Group constant generation:

GC_UNIVERSE_NAME          (idx, [1:  1])  = '0' ;

% Micro- and macro-group structures:

MICRO_NG                  (idx, 1)        = 70 ;
MICRO_E                   (idx, [1:  71]) = [  1.00000E-11  5.00000E-09  1.00000E-08  1.50000E-08  2.00000E-08  2.50000E-08  3.00000E-08  3.50000E-08  4.20000E-08  5.00000E-08  5.80000E-08  6.70000E-08  8.00000E-08  1.00000E-07  1.40000E-07  1.80000E-07  2.20000E-07  2.50000E-07  2.80000E-07  3.00000E-07  3.20000E-07  3.50000E-07  4.00000E-07  5.00000E-07  6.25000E-07  7.80000E-07  8.50000E-07  9.10000E-07  9.50000E-07  9.72000E-07  9.96000E-07  1.02000E-06  1.04500E-06  1.07100E-06  1.09700E-06  1.12300E-06  1.15000E-06  1.30000E-06  1.50000E-06  1.85500E-06  2.10000E-06  2.60000E-06  3.30000E-06  4.00000E-06  9.87700E-06  1.59680E-05  2.77000E-05  4.80520E-05  7.55014E-05  1.48728E-04  3.67262E-04  9.06898E-04  1.42510E-03  2.23945E-03  3.51910E-03  5.50000E-03  9.11800E-03  1.50300E-02  2.47800E-02  4.08500E-02  6.74300E-02  1.11000E-01  1.83000E-01  3.02500E-01  5.00000E-01  8.21000E-01  1.35300E+00  2.23100E+00  3.67900E+00  6.06550E+00  2.00000E+01 ];

MACRO_NG                  (idx, 1)        = 2 ;
MACRO_E                   (idx, [1:   3]) = [  1.00000E+37  6.25000E-07  0.00000E+00 ];

% Micro-group spectrum:

INF_MICRO_FLX             (idx, [1: 140]) = [  8.15511E+04 0.0E+00  3.57402E+05 0.0E+00  8.64781E+05 0.0E+00  1.25359E+06 0.0E+00  1.59453E+06 0.0E+00  3.30792E+06 0.0E+00  3.37025E+06 0.0E+00  4.18865E+06 0.0E+00  4.65823E+06 0.0E+00  4.32579E+06 0.0E+00  3.57403E+06 0.0E+00  2.68315E+06 0.0E+00  3.51270E+06 0.0E+00  2.18277E+06 0.0E+00  1.22371E+06 0.0E+00  9.81157E+05 0.0E+00  3.20746E+05 0.0E+00  9.52075E+05 0.0E+00  8.32302E+05 0.0E+00  1.11046E+06 0.0E+00  7.23497E+05 0.0E+00  4.31909E+05 0.0E+00  2.49697E+05 0.0E+00  2.54607E+05 0.0E+00  2.18422E+05 0.0E+00  1.63700E+05 0.0E+00  2.34405E+05 0.0E+00  3.74019E+04 0.0E+00  4.10353E+04 0.0E+00  3.23187E+04 0.0E+00  1.65182E+04 0.0E+00  2.43517E+04 0.0E+00  1.37486E+04 0.0E+00  1.04834E+04 0.0E+00  1.90129E+03 0.0E+00  1.74529E+03 0.0E+00  1.86815E+03 0.0E+00  1.76388E+03 0.0E+00  1.74203E+03 0.0E+00  1.75602E+03 0.0E+00  1.77399E+03 0.0E+00  1.38811E+03 0.0E+00  2.81686E+03 0.0E+00  4.12971E+03 0.0E+00  4.63667E+03 0.0E+00  1.08747E+04 0.0E+00  7.95652E+03 0.0E+00  5.23733E+03 0.0E+00  2.37041E+03 0.0E+00  1.23852E+03 0.0E+00  6.82161E+02 0.0E+00  7.08471E+02 0.0E+00  1.14776E+03 0.0E+00  9.41955E+02 0.0E+00  1.09367E+03 0.0E+00  8.07937E+02 0.0E+00  5.79370E+02 0.0E+00  1.62099E+02 0.0E+00  3.77617E+01 0.0E+00  1.66607E+01 0.0E+00  1.50644E+01 0.0E+00  4.31470E+00 0.0E+00  2.38181E+00 0.0E+00  2.77318E+00 0.0E+00  4.11068E+00 0.0E+00  2.65600E+00 0.0E+00  0.00000E+00 0.0E+00  1.25690E+00 0.0E+00  1.16265E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Integral parameters:

INF_KINF                  (idx, [1:   2]) = [  1.08630E+00 0.0E+00 ];

% Flux spectra in infinite geometry:

INF_FLX                   (idx, [1:   4]) = [  2.18495E+02 0.0E+00  1.14638E-01 0.0E+00 ];
INF_FISS_FLX              (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Reaction cross sections:

INF_TOT                   (idx, [1:   4]) = [  2.93968E-01 0.0E+00  4.79597E-01 0.0E+00 ];
INF_CAPT                  (idx, [1:   4]) = [  2.82111E-03 0.0E+00  2.89834E-02 0.0E+00 ];
INF_ABS                   (idx, [1:   4]) = [  4.48499E-03 0.0E+00  2.93500E-02 0.0E+00 ];
INF_FISS                  (idx, [1:   4]) = [  1.66387E-03 0.0E+00  3.66519E-04 0.0E+00 ];
INF_NSF                   (idx, [1:   4]) = [  4.86560E-03 0.0E+00  1.05105E-03 0.0E+00 ];
INF_NUBAR                 (idx, [1:   4]) = [  2.92426E+00 0.0E+00  2.86766E+00 0.0E+00 ];
INF_KAPPA                 (idx, [1:   4]) = [  2.08105E+02 0.0E+00  2.08046E+02 0.0E+00 ];
INF_INVV                  (idx, [1:   4]) = [  1.25006E-08 0.0E+00  1.19981E-06 0.0E+00 ];

% Total scattering cross sections:

INF_SCATT0                (idx, [1:   4]) = [  2.89493E-01 0.0E+00  4.50082E-01 0.0E+00 ];
INF_SCATT1                (idx, [1:   4]) = [  1.97512E-02 0.0E+00  3.74309E-03 0.0E+00 ];
INF_SCATT2                (idx, [1:   4]) = [  7.65700E-03 0.0E+00  1.06135E-03 0.0E+00 ];
INF_SCATT3                (idx, [1:   4]) = [  2.47715E-03 0.0E+00  2.99973E-03 0.0E+00 ];
INF_SCATT4                (idx, [1:   4]) = [  1.21602E-03 0.0E+00  1.90004E-03 0.0E+00 ];
INF_SCATT5                (idx, [1:   4]) = [  4.13241E-04 0.0E+00  1.71982E-03 0.0E+00 ];
INF_SCATT6                (idx, [1:   4]) = [  2.22229E-04 0.0E+00  8.88991E-05 0.0E+00 ];
INF_SCATT7                (idx, [1:   4]) = [  4.96989E-05 0.0E+00  2.79143E-04 0.0E+00 ];

% Total scattering production cross sections:

INF_SCATTP0               (idx, [1:   4]) = [  2.89504E-01 0.0E+00  4.50082E-01 0.0E+00 ];
INF_SCATTP1               (idx, [1:   4]) = [  1.97510E-02 0.0E+00  3.74309E-03 0.0E+00 ];
INF_SCATTP2               (idx, [1:   4]) = [  7.65695E-03 0.0E+00  1.06135E-03 0.0E+00 ];
INF_SCATTP3               (idx, [1:   4]) = [  2.47726E-03 0.0E+00  2.99973E-03 0.0E+00 ];
INF_SCATTP4               (idx, [1:   4]) = [  1.21576E-03 0.0E+00  1.90004E-03 0.0E+00 ];
INF_SCATTP5               (idx, [1:   4]) = [  4.13331E-04 0.0E+00  1.71982E-03 0.0E+00 ];
INF_SCATTP6               (idx, [1:   4]) = [  2.21983E-04 0.0E+00  8.88991E-05 0.0E+00 ];
INF_SCATTP7               (idx, [1:   4]) = [  4.97508E-05 0.0E+00  2.79143E-04 0.0E+00 ];

% Diffusion parameters:

INF_TRANSPXS              (idx, [1:   4]) = [  2.35765E-01 0.0E+00  4.74810E-01 0.0E+00 ];
INF_DIFFCOEF              (idx, [1:   4]) = [  1.41383E+00 0.0E+00  7.02035E-01 0.0E+00 ];

% Reduced absoption and removal:

INF_RABSXS                (idx, [1:   4]) = [  4.47442E-03 0.0E+00  2.93500E-02 0.0E+00 ];
INF_REMXS                 (idx, [1:   4]) = [  4.50043E-03 0.0E+00  4.86584E-02 0.0E+00 ];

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

INF_S0                    (idx, [1:   8]) = [  2.89467E-01 0.0E+00  2.57792E-05 0.0E+00  1.91433E-02 0.0E+00  4.30939E-01 0.0E+00 ];
INF_S1                    (idx, [1:   8]) = [  1.97574E-02 0.0E+00 -6.18873E-06 0.0E+00 -2.15493E-03 0.0E+00  5.89802E-03 0.0E+00 ];
INF_S2                    (idx, [1:   8]) = [  7.65707E-03 0.0E+00 -7.18372E-08 0.0E+00 -5.80526E-04 0.0E+00  1.64188E-03 0.0E+00 ];
INF_S3                    (idx, [1:   8]) = [  2.47766E-03 0.0E+00 -5.01919E-07 0.0E+00 -3.89847E-04 0.0E+00  3.38958E-03 0.0E+00 ];
INF_S4                    (idx, [1:   8]) = [  1.21615E-03 0.0E+00 -1.25340E-07 0.0E+00 -2.32137E-04 0.0E+00  2.13218E-03 0.0E+00 ];
INF_S5                    (idx, [1:   8]) = [  4.13047E-04 0.0E+00  1.94653E-07 0.0E+00 -2.76017E-04 0.0E+00  1.99583E-03 0.0E+00 ];
INF_S6                    (idx, [1:   8]) = [  2.22323E-04 0.0E+00 -9.39718E-08 0.0E+00 -1.20012E-04 0.0E+00  2.08911E-04 0.0E+00 ];
INF_S7                    (idx, [1:   8]) = [  4.90375E-05 0.0E+00  6.61425E-07 0.0E+00 -1.10805E-04 0.0E+00  3.89949E-04 0.0E+00 ];

% Scattering production matrixes:

INF_SP0                   (idx, [1:   8]) = [  2.89478E-01 0.0E+00  2.57792E-05 0.0E+00  1.91433E-02 0.0E+00  4.30939E-01 0.0E+00 ];
INF_SP1                   (idx, [1:   8]) = [  1.97571E-02 0.0E+00 -6.18873E-06 0.0E+00 -2.15493E-03 0.0E+00  5.89802E-03 0.0E+00 ];
INF_SP2                   (idx, [1:   8]) = [  7.65703E-03 0.0E+00 -7.18372E-08 0.0E+00 -5.80526E-04 0.0E+00  1.64188E-03 0.0E+00 ];
INF_SP3                   (idx, [1:   8]) = [  2.47776E-03 0.0E+00 -5.01919E-07 0.0E+00 -3.89847E-04 0.0E+00  3.38958E-03 0.0E+00 ];
INF_SP4                   (idx, [1:   8]) = [  1.21589E-03 0.0E+00 -1.25340E-07 0.0E+00 -2.32137E-04 0.0E+00  2.13218E-03 0.0E+00 ];
INF_SP5                   (idx, [1:   8]) = [  4.13136E-04 0.0E+00  1.94653E-07 0.0E+00 -2.76017E-04 0.0E+00  1.99583E-03 0.0E+00 ];
INF_SP6                   (idx, [1:   8]) = [  2.22077E-04 0.0E+00 -9.39718E-08 0.0E+00 -1.20012E-04 0.0E+00  2.08911E-04 0.0E+00 ];
INF_SP7                   (idx, [1:   8]) = [  4.90894E-05 0.0E+00  6.61425E-07 0.0E+00 -1.10805E-04 0.0E+00  3.89949E-04 0.0E+00 ];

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

CMM_TRANSPXS              (idx, [1:   4]) = [  2.21940E-01 0.0E+00 -2.93386E-01 0.0E+00 ];
CMM_TRANSPXS_X            (idx, [1:   4]) = [  2.10825E-01 0.0E+00 -2.15951E+00 0.0E+00 ];
CMM_TRANSPXS_Y            (idx, [1:   4]) = [  2.08614E-01 0.0E+00 -1.24731E+00 0.0E+00 ];
CMM_TRANSPXS_Z            (idx, [1:   4]) = [  2.51235E-01 0.0E+00 -1.11599E-01 0.0E+00 ];
CMM_DIFFCOEF              (idx, [1:   4]) = [  1.50191E+00 0.0E+00 -1.13616E+00 0.0E+00 ];
CMM_DIFFCOEF_X            (idx, [1:   4]) = [  1.58109E+00 0.0E+00 -1.54356E-01 0.0E+00 ];
CMM_DIFFCOEF_Y            (idx, [1:   4]) = [  1.59785E+00 0.0E+00 -2.67242E-01 0.0E+00 ];
CMM_DIFFCOEF_Z            (idx, [1:   4]) = [  1.32678E+00 0.0E+00 -2.98688E+00 0.0E+00 ];

% Delayed neutron parameters (Meulekamp method):

BETA_EFF                  (idx, [1:  14]) = [  3.80492E-03 0.05035  4.42672E-05 0.32517  6.41516E-04 0.11016  5.93417E-04 0.12007  1.63367E-03 0.07654  6.98308E-04 0.11533  1.93749E-04 0.31463 ];
LAMBDA                    (idx, [1:  14]) = [  8.03060E-01 0.15454  1.28370E-02 0.01180  3.00759E-02 0.00075  1.11315E-01 0.00408  3.28867E-01 0.00292  1.25691E+00 0.01311  7.35354E+00 0.08924 ];

