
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
START_DATE                (idx, [1: 24])  = 'Sun Dec 13 21:41:36 2026' ;
COMPLETE_DATE             (idx, [1: 24])  = 'Sun Dec 13 21:42:15 2026' ;

% Run parameters:

POP                       (idx, 1)        = 10000 ;
CYCLES                    (idx, 1)        = 20 ;
SKIP                      (idx, 1)        = 10 ;
BATCH_INTERVAL            (idx, 1)        = 1 ;
SRC_NORM_MODE             (idx, 1)        = 2 ;
SEED                      (idx, 1)        = 1797194496 ;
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
ST_FRAC                   (idx, [1:   4]) = [  2.20032E-03 0.01407  0.00000E+00 0.0E+00 ];
DT_FRAC                   (idx, [1:   4]) = [  9.97800E-01 3.1E-05  0.00000E+00 0.0E+00 ];
DT_EFF                    (idx, [1:   4]) = [  6.53031E-01 0.00110  0.00000E+00 0.0E+00 ];
REA_SAMPLING_EFF          (idx, [1:   4]) = [  1.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
REA_SAMPLING_FAIL         (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
TOT_COL_EFF               (idx, [1:   4]) = [  6.53768E-01 0.00109  0.00000E+00 0.0E+00 ];
AVG_TRACKING_LOOPS        (idx, [1:   8]) = [  2.47844E+00 0.00115  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
AVG_TRACKS                (idx, [1:   4]) = [  6.39666E+01 0.00315  0.00000E+00 0.0E+00 ];
AVG_REAL_COL              (idx, [1:   4]) = [  6.39495E+01 0.00316  0.00000E+00 0.0E+00 ];
AVG_VIRT_COL              (idx, [1:   4]) = [  3.38711E+01 0.00497  0.00000E+00 0.0E+00 ];
AVG_SURF_CROSS            (idx, [1:   4]) = [  2.46168E-02 0.01701  0.00000E+00 0.0E+00 ];
LOST_PARTICLES            (idx, 1)        = 0 ;

% Run statistics:

CYCLE_IDX                 (idx, 1)        = 20 ;
SOURCE_POPULATION         (idx, 1)        = 200162 ;
MEAN_POP_SIZE             (idx, [1:  2])  = [  1.00081E+04 0.00641 ];
MEAN_POP_WGT              (idx, [1:  2])  = [  1.00081E+04 0.00641 ];
SIMULATION_COMPLETED      (idx, 1)        = 1 ;

% Running times:

TOT_CPU_TIME              (idx, 1)        =  6.44646E-01 ;
RUNNING_TIME              (idx, 1)        =  6.48417E-01 ;
INIT_TIME                 (idx, [1:  2])  = [  3.41833E-02  3.41833E-02 ];
PROCESS_TIME              (idx, [1:  2])  = [  5.05000E-03  5.05000E-03 ];
TRANSPORT_CYCLE_TIME      (idx, [1:  3])  = [  6.09183E-01  6.09183E-01  0.00000E+00 ];
MPI_OVERHEAD_TIME         (idx, [1:  2])  = [  0.00000E+00  0.00000E+00 ];
ESTIMATED_RUNNING_TIME    (idx, [1:  2])  = [  6.48400E-01  0.00000E+00 ];
CPU_USAGE                 (idx, 1)        = 0.99418 ;
TRANSPORT_CPU_USAGE       (idx, [1:   2]) = [  9.96636E-01 0.00052 ];
OMP_PARALLEL_FRAC         (idx, 1)        =  9.43915E-01 ;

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

NORM_COEF                 (idx, [1:   4]) = [  9.97668E-05 0.00187  0.00000E+00 0.0E+00 ];

% Analog reaction rate estimators:

CONVERSION_RATIO          (idx, [1:   2]) = [  1.12256E+00 0.00478 ];
U235_FISS                 (idx, [1:   4]) = [  4.10330E-03 0.02820  1.12877E-02 0.02656 ];
U238_FISS                 (idx, [1:   4]) = [  5.11228E-02 0.00982  1.40739E-01 0.00877 ];
PU239_FISS                (idx, [1:   4]) = [  2.32164E-01 0.00639  6.39069E-01 0.00304 ];
PU240_FISS                (idx, [1:   4]) = [  2.55295E-02 0.01802  7.02729E-02 0.01713 ];
PU241_FISS                (idx, [1:   4]) = [  3.69082E-02 0.00985  1.01613E-01 0.00915 ];
U235_CAPT                 (idx, [1:   4]) = [  1.20708E-03 0.07592  1.94952E-03 0.07609 ];
U238_CAPT                 (idx, [1:   4]) = [  3.48742E-01 0.00234  5.63059E-01 0.00262 ];
PU239_CAPT                (idx, [1:   4]) = [  6.76831E-02 0.00879  1.09262E-01 0.00800 ];
PU240_CAPT                (idx, [1:   4]) = [  3.85141E-02 0.00935  6.21783E-02 0.00906 ];
PU241_CAPT                (idx, [1:   4]) = [  7.21477E-03 0.02428  1.16514E-02 0.02485 ];

% Neutron balance (particles/weight):

BALA_SRC_NEUTRON_SRC        (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_SRC_NEUTRON_FISS       (idx, [1:  2])  = [ 200162 2.00000E+05 ];
BALA_SRC_NEUTRON_NXN        (idx, [1:  2])  = [ 0 4.13799E+02 ];
BALA_SRC_NEUTRON_VR         (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_SRC_NEUTRON_TOT        (idx, [1:  2])  = [ 200162 2.00414E+05 ];

BALA_LOSS_NEUTRON_CAPT       (idx, [1:  2])  = [ 123996 1.24177E+05 ];
BALA_LOSS_NEUTRON_FISS       (idx, [1:  2])  = [ 72749 7.28173E+04 ];
BALA_LOSS_NEUTRON_LEAK       (idx, [1:  2])  = [ 3417 3.41986E+03 ];
BALA_LOSS_NEUTRON_CUT        (idx, [1:  2])  = [ 0 0.00000E+00 ];
BALA_LOSS_NEUTRON_TOT        (idx, [1:  2])  = [ 200162 2.00414E+05 ];

BALA_NEUTRON_DIFF            (idx, [1:  2])  = [ 0 1.28057E-09 ];

% Normalized total reaction rates (neutrons):

TOT_POWER                 (idx, [1:   2]) = [  1.21699E-11 0.00109 ];
TOT_POWDENS               (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_GENRATE               (idx, [1:   2]) = [  1.06741E+00 0.00112 ];
TOT_FISSRATE              (idx, [1:   2]) = [  3.65003E-01 0.00109 ];
TOT_CAPTRATE              (idx, [1:   2]) = [  6.17932E-01 0.00097 ];
TOT_ABSRATE               (idx, [1:   2]) = [  9.82934E-01 0.00034 ];
TOT_SRCRATE               (idx, [1:   2]) = [  9.97668E-01 0.00187 ];
TOT_FLUX                  (idx, [1:   2]) = [  2.17958E+02 0.00219 ];
TOT_PHOTON_PRODRATE       (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];
TOT_LEAKRATE              (idx, [1:   2]) = [  1.70655E-02 0.01968 ];
ALBEDO_LEAKRATE           (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_LOSSRATE              (idx, [1:   2]) = [  1.00000E+00 0.0E+00 ];
TOT_CUTRATE               (idx, [1:   2]) = [  0.00000E+00 0.0E+00 ];
TOT_RR                    (idx, [1:   2]) = [  6.39230E+01 0.00216 ];
INI_FMASS                 (idx, 1)        =  0.00000E+00 ;
TOT_FMASS                 (idx, 1)        =  0.00000E+00 ;

% Fission neutron and energy production:

NUBAR                     (idx, [1:   2]) = [  2.92438E+00 6.0E-05 ];
FISSE                     (idx, [1:   2]) = [  2.08104E+02 2.1E-06 ];

% Criticality eigenvalues:

ANA_KEFF                  (idx, [1:   6]) = [  1.06356E+00 0.00406  1.06052E+00 0.00389  3.87929E-03 0.06157 ];
IMP_KEFF                  (idx, [1:   2]) = [  1.06972E+00 0.00114 ];
COL_KEFF                  (idx, [1:   2]) = [  1.06996E+00 0.00179 ];
ABS_KEFF                  (idx, [1:   2]) = [  1.06972E+00 0.00114 ];
ABS_KINF                  (idx, [1:   2]) = [  1.08833E+00 0.00128 ];
GEOM_ALBEDO               (idx, [1:   6]) = [  1.00000E+00 0.0E+00  1.00000E+00 0.0E+00  1.00000E+00 0.0E+00 ];

% ALF (Average lethargy of neutrons causing fission):
% Based on E0 = 2.000000E+01 MeV

ANA_ALF                   (idx, [1:   2]) = [  5.05059E+00 0.00192 ];
IMP_ALF                   (idx, [1:   2]) = [  5.04576E+00 0.00111 ];

% EALF (Energy corresponding to average lethargy of neutrons causing fission):

ANA_EALF                  (idx, [1:   2]) = [  1.28224E-01 0.00960 ];
IMP_EALF                  (idx, [1:   2]) = [  1.28769E-01 0.00559 ];

% AFGE (Average energy of neutrons causing fission):

ANA_AFGE                  (idx, [1:   2]) = [  8.38407E-01 0.00618 ];
IMP_AFGE                  (idx, [1:   2]) = [  8.38357E-01 0.00256 ];

% Forward-weighted delayed neutron parameters:

FWD_ANA_BETA_ZERO         (idx, [1:  14]) = [  4.37317E-03 0.03062  1.25395E-04 0.15342  9.14090E-04 0.06438  6.55448E-04 0.08131  1.74942E-03 0.05894  6.67409E-04 0.07570  2.61409E-04 0.14753 ];
FWD_ANA_LAMBDA            (idx, [1:  14]) = [  8.23543E-01 0.08241  1.08271E-02 0.09661  3.01296E-02 0.00072  1.12155E-01 0.00381  3.27313E-01 0.00276  1.21952E+00 0.01728  7.41315E+00 0.09408 ];

% Beta-eff using Meulekamp's method:

ADJ_MEULEKAMP_BETA_EFF    (idx, [1:  14]) = [  3.92972E-03 0.04320  1.12896E-04 0.24744  8.41699E-04 0.08524  5.44077E-04 0.07064  1.60027E-03 0.05921  6.11259E-04 0.11251  2.19517E-04 0.14958 ];
ADJ_MEULEKAMP_LAMBDA      (idx, [1:  14]) = [  8.16976E-01 0.09100  1.27271E-02 0.00712  3.01414E-02 0.00091  1.12117E-01 0.00516  3.28656E-01 0.00317  1.21562E+00 0.02091  8.33043E+00 0.06111 ];

% Adjoint weighted time constants using Nauchi's method:

ADJ_NAUCHI_GEN_TIME       (idx, [1:   6]) = [  4.50225E-07 0.01639  4.49292E-07 0.01619  6.39823E-07 0.14721 ];
ADJ_NAUCHI_LIFETIME       (idx, [1:   6]) = [  4.78965E-07 0.01786  4.77959E-07 0.01760  6.84070E-07 0.14884 ];
ADJ_NAUCHI_BETA_EFF       (idx, [1:  14]) = [  3.60758E-03 0.06853  8.50270E-05 0.43696  7.03058E-04 0.14375  5.04999E-04 0.16609  1.55743E-03 0.08721  5.47128E-04 0.14358  2.09941E-04 0.30389 ];
ADJ_NAUCHI_LAMBDA         (idx, [1:  14]) = [  7.48559E-01 0.16511  1.27112E-02 0.01746  3.01128E-02 0.00163  1.11694E-01 0.00795  3.26830E-01 0.00454  1.22186E+00 0.03054  7.55672E+00 0.13093 ];

% Adjoint weighted time constants using IFP:

ADJ_IFP_GEN_TIME          (idx, [1:   6]) = [  3.38111E-07 0.14620  3.35080E-07 0.14671  7.56407E-07 0.68780 ];
ADJ_IFP_LIFETIME          (idx, [1:   6]) = [  3.59868E-07 0.14648  3.56666E-07 0.14702  8.00731E-07 0.68674 ];
ADJ_IFP_IMP_BETA_EFF      (idx, [1:  14]) = [  2.19555E-03 0.25180  2.55835E-04 0.68831  3.68503E-04 0.59732  4.27691E-04 0.68662  8.29187E-04 0.42602  3.14332E-04 0.55902  0.00000E+00 0.0E+00 ];
ADJ_IFP_IMP_LAMBDA        (idx, [1:  14]) = [  3.72441E-01 0.33341  1.30401E-02 0.04286  3.00084E-02 0.00206  1.13274E-01 0.02709  3.21015E-01 0.01581  1.32460E+00 0.00451  0.00000E+00 0.0E+00 ];
ADJ_IFP_ANA_BETA_EFF      (idx, [1:  14]) = [  2.01010E-03 0.25115  2.33692E-04 0.69016  3.31994E-04 0.56567  4.02200E-04 0.65101  7.61717E-04 0.40517  2.80503E-04 0.57212  0.00000E+00 0.0E+00 ];
ADJ_IFP_ANA_LAMBDA        (idx, [1:  14]) = [  3.69210E-01 0.33511  1.30401E-02 0.04286  3.00084E-02 0.00206  1.13274E-01 0.02709  3.20179E-01 0.01607  1.32613E+00 0.00566  0.00000E+00 0.0E+00 ];
ADJ_IFP_ROSSI_ALPHA       (idx, [1:   2]) = [ -7.14948E+03 0.21974 ];

% Adjoint weighted time constants using perturbation technique:

ADJ_PERT_GEN_TIME         (idx, [1:   2]) = [  4.28797E-07 0.01029 ];
ADJ_PERT_LIFETIME         (idx, [1:   2]) = [  4.55958E-07 0.01008 ];
ADJ_PERT_BETA_EFF         (idx, [1:   2]) = [  3.59575E-03 0.01935 ];
ADJ_PERT_ROSSI_ALPHA      (idx, [1:   2]) = [ -8.41214E+03 0.02434 ];

% Inverse neutron speed :

ANA_INV_SPD               (idx, [1:   2]) = [  1.28236E-08 0.01262 ];

% Analog slowing-down and thermal neutron lifetime (total/prompt/delayed):

ANA_SLOW_TIME             (idx, [1:   6]) = [  9.76660E-05 0.02100  9.76495E-05 0.02169  1.62317E-05 0.59206 ];
ANA_THERM_TIME            (idx, [1:   6]) = [  3.94289E-05 0.04343  3.94101E-05 0.04465  5.92734E-06 0.64684 ];
ANA_THERM_FRAC            (idx, [1:   6]) = [  3.45888E-03 0.03960  3.45389E-03 0.04163  5.44438E-03 0.63739 ];
ANA_DELAYED_EMTIME        (idx, [1:   2]) = [  1.04428E+01 0.04874 ];
ANA_MEAN_NCOL             (idx, [1:   4]) = [  6.39495E+01 0.00316  3.50024E+01 0.00452 ];

% Group constant generation:

GC_UNIVERSE_NAME          (idx, [1:  1])  = '0' ;

% Micro- and macro-group structures:

MICRO_NG                  (idx, 1)        = 70 ;
MICRO_E                   (idx, [1:  71]) = [  1.00000E-11  5.00000E-09  1.00000E-08  1.50000E-08  2.00000E-08  2.50000E-08  3.00000E-08  3.50000E-08  4.20000E-08  5.00000E-08  5.80000E-08  6.70000E-08  8.00000E-08  1.00000E-07  1.40000E-07  1.80000E-07  2.20000E-07  2.50000E-07  2.80000E-07  3.00000E-07  3.20000E-07  3.50000E-07  4.00000E-07  5.00000E-07  6.25000E-07  7.80000E-07  8.50000E-07  9.10000E-07  9.50000E-07  9.72000E-07  9.96000E-07  1.02000E-06  1.04500E-06  1.07100E-06  1.09700E-06  1.12300E-06  1.15000E-06  1.30000E-06  1.50000E-06  1.85500E-06  2.10000E-06  2.60000E-06  3.30000E-06  4.00000E-06  9.87700E-06  1.59680E-05  2.77000E-05  4.80520E-05  7.55014E-05  1.48728E-04  3.67262E-04  9.06898E-04  1.42510E-03  2.23945E-03  3.51910E-03  5.50000E-03  9.11800E-03  1.50300E-02  2.47800E-02  4.08500E-02  6.74300E-02  1.11000E-01  1.83000E-01  3.02500E-01  5.00000E-01  8.21000E-01  1.35300E+00  2.23100E+00  3.67900E+00  6.06550E+00  2.00000E+01 ];

MACRO_NG                  (idx, 1)        = 2 ;
MACRO_E                   (idx, [1:   3]) = [  1.00000E+37  6.25000E-07  0.00000E+00 ];

% Micro-group spectrum:

INF_MICRO_FLX             (idx, [1: 140]) = [  8.37691E+04 0.0E+00  3.59137E+05 0.0E+00  8.69611E+05 0.0E+00  1.25166E+06 0.0E+00  1.59194E+06 0.0E+00  3.31311E+06 0.0E+00  3.36652E+06 0.0E+00  4.15936E+06 0.0E+00  4.61336E+06 0.0E+00  4.32194E+06 0.0E+00  3.56986E+06 0.0E+00  2.67697E+06 0.0E+00  3.49343E+06 0.0E+00  2.17875E+06 0.0E+00  1.22303E+06 0.0E+00  9.76197E+05 0.0E+00  3.17329E+05 0.0E+00  9.44118E+05 0.0E+00  8.29799E+05 0.0E+00  1.10361E+06 0.0E+00  7.17809E+05 0.0E+00  4.19755E+05 0.0E+00  2.42534E+05 0.0E+00  2.49941E+05 0.0E+00  2.16575E+05 0.0E+00  1.58140E+05 0.0E+00  2.25169E+05 0.0E+00  3.61957E+04 0.0E+00  3.96228E+04 0.0E+00  3.05157E+04 0.0E+00  1.58902E+04 0.0E+00  2.25308E+04 0.0E+00  1.30639E+04 0.0E+00  9.80493E+03 0.0E+00  1.71779E+03 0.0E+00  1.76665E+03 0.0E+00  1.73450E+03 0.0E+00  1.76750E+03 0.0E+00  1.66003E+03 0.0E+00  1.67675E+03 0.0E+00  1.61748E+03 0.0E+00  1.41211E+03 0.0E+00  2.58849E+03 0.0E+00  4.20493E+03 0.0E+00  4.52797E+03 0.0E+00  9.13646E+03 0.0E+00  6.65983E+03 0.0E+00  4.85682E+03 0.0E+00  2.25971E+03 0.0E+00  1.20416E+03 0.0E+00  6.22084E+02 0.0E+00  6.25366E+02 0.0E+00  9.31857E+02 0.0E+00  9.02191E+02 0.0E+00  1.03291E+03 0.0E+00  9.17541E+02 0.0E+00  5.48981E+02 0.0E+00  1.82803E+02 0.0E+00  5.86934E+01 0.0E+00  5.75592E+01 0.0E+00  2.43553E+01 0.0E+00  1.97845E+01 0.0E+00  9.95745E+00 0.0E+00  9.65429E+00 0.0E+00  8.16677E+00 0.0E+00  5.22907E+00 0.0E+00  2.49772E+00 0.0E+00  0.00000E+00 0.0E+00  1.01048E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Integral parameters:

INF_KINF                  (idx, [1:   2]) = [  1.08798E+00 0.0E+00 ];

% Flux spectra in infinite geometry:

INF_FLX                   (idx, [1:   4]) = [  2.17865E+02 0.0E+00  1.04462E-01 0.0E+00 ];
INF_FISS_FLX              (idx, [1:   4]) = [  0.00000E+00 0.0E+00  0.00000E+00 0.0E+00 ];

% Reaction cross sections:

INF_TOT                   (idx, [1:   4]) = [  2.93200E-01 0.0E+00  4.81805E-01 0.0E+00 ];
INF_CAPT                  (idx, [1:   4]) = [  2.82239E-03 0.0E+00  2.95380E-02 0.0E+00 ];
INF_ABS                   (idx, [1:   4]) = [  4.49771E-03 0.0E+00  2.97932E-02 0.0E+00 ];
INF_FISS                  (idx, [1:   4]) = [  1.67532E-03 0.0E+00  2.55220E-04 0.0E+00 ];
INF_NSF                   (idx, [1:   4]) = [  4.89930E-03 0.0E+00  7.31240E-04 0.0E+00 ];
INF_NUBAR                 (idx, [1:   4]) = [  2.92439E+00 0.0E+00  2.86514E+00 0.0E+00 ];
INF_KAPPA                 (idx, [1:   4]) = [  2.08104E+02 0.0E+00  2.08035E+02 0.0E+00 ];
INF_INVV                  (idx, [1:   4]) = [  1.22481E-08 0.0E+00  1.22632E-06 0.0E+00 ];

% Total scattering cross sections:

INF_SCATT0                (idx, [1:   4]) = [  2.88701E-01 0.0E+00  4.51294E-01 0.0E+00 ];
INF_SCATT1                (idx, [1:   4]) = [  1.99485E-02 0.0E+00  5.49229E-03 0.0E+00 ];
INF_SCATT2                (idx, [1:   4]) = [  7.69750E-03 0.0E+00 -3.76061E-03 0.0E+00 ];
INF_SCATT3                (idx, [1:   4]) = [  2.49576E-03 0.0E+00  1.33028E-03 0.0E+00 ];
INF_SCATT4                (idx, [1:   4]) = [  1.26875E-03 0.0E+00  1.59950E-03 0.0E+00 ];
INF_SCATT5                (idx, [1:   4]) = [  4.95462E-04 0.0E+00  5.24249E-04 0.0E+00 ];
INF_SCATT6                (idx, [1:   4]) = [  1.63530E-04 0.0E+00 -2.03117E-04 0.0E+00 ];
INF_SCATT7                (idx, [1:   4]) = [  8.11925E-05 0.0E+00 -1.09152E-03 0.0E+00 ];

% Total scattering production cross sections:

INF_SCATTP0               (idx, [1:   4]) = [  2.88711E-01 0.0E+00  4.51294E-01 0.0E+00 ];
INF_SCATTP1               (idx, [1:   4]) = [  1.99492E-02 0.0E+00  5.49229E-03 0.0E+00 ];
INF_SCATTP2               (idx, [1:   4]) = [  7.69776E-03 0.0E+00 -3.76061E-03 0.0E+00 ];
INF_SCATTP3               (idx, [1:   4]) = [  2.49568E-03 0.0E+00  1.33028E-03 0.0E+00 ];
INF_SCATTP4               (idx, [1:   4]) = [  1.26911E-03 0.0E+00  1.59950E-03 0.0E+00 ];
INF_SCATTP5               (idx, [1:   4]) = [  4.95570E-04 0.0E+00  5.24249E-04 0.0E+00 ];
INF_SCATTP6               (idx, [1:   4]) = [  1.63677E-04 0.0E+00 -2.03117E-04 0.0E+00 ];
INF_SCATTP7               (idx, [1:   4]) = [  8.12493E-05 0.0E+00 -1.09152E-03 0.0E+00 ];

% Diffusion parameters:

INF_TRANSPXS              (idx, [1:   4]) = [  2.35371E-01 0.0E+00  4.75371E-01 0.0E+00 ];
INF_DIFFCOEF              (idx, [1:   4]) = [  1.41620E+00 0.0E+00  7.01206E-01 0.0E+00 ];

% Reduced absoption and removal:

INF_RABSXS                (idx, [1:   4]) = [  4.48824E-03 0.0E+00  2.97932E-02 0.0E+00 ];
INF_REMXS                 (idx, [1:   4]) = [  4.52058E-03 0.0E+00  4.64032E-02 0.0E+00 ];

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

INF_S0                    (idx, [1:   8]) = [  2.88679E-01 0.0E+00  2.22963E-05 0.0E+00  1.58917E-02 0.0E+00  4.35402E-01 0.0E+00 ];
INF_S1                    (idx, [1:   8]) = [  1.99544E-02 0.0E+00 -5.84549E-06 0.0E+00 -2.17521E-03 0.0E+00  7.66750E-03 0.0E+00 ];
INF_S2                    (idx, [1:   8]) = [  7.69826E-03 0.0E+00 -7.67619E-07 0.0E+00 -3.42831E-04 0.0E+00 -3.41778E-03 0.0E+00 ];
INF_S3                    (idx, [1:   8]) = [  2.49585E-03 0.0E+00 -8.92082E-08 0.0E+00 -3.74471E-05 0.0E+00  1.36772E-03 0.0E+00 ];
INF_S4                    (idx, [1:   8]) = [  1.26879E-03 0.0E+00 -3.25402E-08 0.0E+00 -2.50658E-04 0.0E+00  1.85016E-03 0.0E+00 ];
INF_S5                    (idx, [1:   8]) = [  4.95659E-04 0.0E+00 -1.96530E-07 0.0E+00 -4.05740E-05 0.0E+00  5.64823E-04 0.0E+00 ];
INF_S6                    (idx, [1:   8]) = [  1.63435E-04 0.0E+00  9.53929E-08 0.0E+00 -2.34767E-04 0.0E+00  3.16498E-05 0.0E+00 ];
INF_S7                    (idx, [1:   8]) = [  8.11799E-05 0.0E+00  1.25897E-08 0.0E+00  4.71829E-05 0.0E+00 -1.13870E-03 0.0E+00 ];

% Scattering production matrixes:

INF_SP0                   (idx, [1:   8]) = [  2.88688E-01 0.0E+00  2.22963E-05 0.0E+00  1.58917E-02 0.0E+00  4.35402E-01 0.0E+00 ];
INF_SP1                   (idx, [1:   8]) = [  1.99551E-02 0.0E+00 -5.84549E-06 0.0E+00 -2.17521E-03 0.0E+00  7.66750E-03 0.0E+00 ];
INF_SP2                   (idx, [1:   8]) = [  7.69853E-03 0.0E+00 -7.67619E-07 0.0E+00 -3.42831E-04 0.0E+00 -3.41778E-03 0.0E+00 ];
INF_SP3                   (idx, [1:   8]) = [  2.49577E-03 0.0E+00 -8.92082E-08 0.0E+00 -3.74471E-05 0.0E+00  1.36772E-03 0.0E+00 ];
INF_SP4                   (idx, [1:   8]) = [  1.26914E-03 0.0E+00 -3.25402E-08 0.0E+00 -2.50658E-04 0.0E+00  1.85016E-03 0.0E+00 ];
INF_SP5                   (idx, [1:   8]) = [  4.95766E-04 0.0E+00 -1.96530E-07 0.0E+00 -4.05740E-05 0.0E+00  5.64823E-04 0.0E+00 ];
INF_SP6                   (idx, [1:   8]) = [  1.63582E-04 0.0E+00  9.53929E-08 0.0E+00 -2.34767E-04 0.0E+00  3.16498E-05 0.0E+00 ];
INF_SP7                   (idx, [1:   8]) = [  8.12367E-05 0.0E+00  1.25897E-08 0.0E+00  4.71829E-05 0.0E+00 -1.13870E-03 0.0E+00 ];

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

CMM_TRANSPXS              (idx, [1:   4]) = [  2.24465E-01 0.0E+00 -1.10252E+00 0.0E+00 ];
CMM_TRANSPXS_X            (idx, [1:   4]) = [  2.12913E-01 0.0E+00 -9.23909E-01 0.0E+00 ];
CMM_TRANSPXS_Y            (idx, [1:   4]) = [  2.09858E-01 0.0E+00 -4.11478E-01 0.0E+00 ];
CMM_TRANSPXS_Z            (idx, [1:   4]) = [  2.56199E-01 0.0E+00  1.26331E+00 0.0E+00 ];
CMM_DIFFCOEF              (idx, [1:   4]) = [  1.48501E+00 0.0E+00 -3.02339E-01 0.0E+00 ];
CMM_DIFFCOEF_X            (idx, [1:   4]) = [  1.56559E+00 0.0E+00 -3.60786E-01 0.0E+00 ];
CMM_DIFFCOEF_Y            (idx, [1:   4]) = [  1.58838E+00 0.0E+00 -8.10088E-01 0.0E+00 ];
CMM_DIFFCOEF_Z            (idx, [1:   4]) = [  1.30107E+00 0.0E+00  2.63858E-01 0.0E+00 ];

% Delayed neutron parameters (Meulekamp method):

BETA_EFF                  (idx, [1:  14]) = [  3.92972E-03 0.04320  1.12896E-04 0.24744  8.41699E-04 0.08524  5.44077E-04 0.07064  1.60027E-03 0.05921  6.11259E-04 0.11251  2.19517E-04 0.14958 ];
LAMBDA                    (idx, [1:  14]) = [  8.16976E-01 0.09100  1.27271E-02 0.00712  3.01414E-02 0.00091  1.12117E-01 0.00516  3.28656E-01 0.00317  1.21562E+00 0.02091  8.33043E+00 0.06111 ];

