MACHINE:=$(shell uname -m)
ifeq ($(MACHINE),amd64)
ARCH:=x86_64
else # !amd64
ifeq ($(MACHINE),arm64)
ARCH:=aarch64
else # !arm64
ifeq ($(MACHINE),powerpc)
ARCH:=ppc64le
else # !powerpc
ARCH:=$(MACHINE)
endif # ?powerpc
endif # ?arm64
endif # ?amd64
AR:=ar
ARFLAGS:=rsv
ifndef LIBPVN
LIBPVN:=../../libpvn
endif # !LIBPVN
MK=$(LIBPVN)/src/pvn.mk
include $(MK)
FC:=$(PVN_FC)
FCFLAGS=$(PVN_FCFLAGS)
# Fortran kinds
ifndef REAL32
REAL32:=4
endif # !REAL32
ifndef REAL64
REAL64:=8
endif # !REAL64
ifndef REAL80
REAL80:=10
endif # !REAL80
ifndef REAL128
REAL128:=16
endif # !REAL128
ifndef INT32
INT32:=4
endif # !INT32
ifndef INT64
INT64:=8
endif # !INT64
ifndef INT
INT:=$(INT32)
endif # !INT
ifeq ($(findstring gfortran,$(FC)),gfortran)
ifeq ($(INT),$(INT64))
FCFLAGS += -fdefault-integer-8
endif # ?INT
FCFLAGS += $(shell if [ `$(FC) -dumpversion | cut -f1 -d.` -ge 16 ]; then echo -DHAVE_FNPI=3; fi)
ifeq ($(ARCH),x86_64)
REAL_KINDS:=$(REAL32),$(REAL64),$(REAL80),$(REAL128)
else # !x86_64
REAL_KINDS:=$(REAL32),$(REAL64),$(REAL128)
endif # ?x86_64
else # !gfortran
ifeq ($(findstring flang,$(FC)),flang)
ifeq ($(INT),$(INT64))
FCFLAGS += -fdefault-integer-8
endif # INT64
ifeq ($(ARCH),x86_64)
REAL_KINDS:=$(REAL32),$(REAL64)
else # !x86_64
FCFLAGS += -DHAVE_FNPI=3
REAL_KINDS:=$(REAL32),$(REAL64),$(REAL128)
endif # ?x86_64
else # !flang
ifeq ($(INT),$(INT64))
FCFLAGS += -i8
endif # INT64
ifeq ($(findstring ifx,$(FC)),ifx)
FCFLAGS += -DHAVE_FNPI=3
REAL_KINDS:=$(REAL32),$(REAL64),$(REAL128)
else # !ifx
REAL_KINDS:=$(REAL32),$(REAL64)
endif # ?ifx
endif # ?flang
endif # ?gfortran
ifndef IEEE
IEEE:=0
endif # !IEEE
ifeq ($(IEEE),1)
FCFLAGS += -DUSE_IEEE_INTRINSIC=$(IEEE)
endif # ?IEEE
ifeq ($(IEEE),2)
PVN_SARITH:=-DGFMMA=PVN_SFMMA
PVN_DARITH:=-DGFMMA=PVN_DFMMA
PVN_XARITH:=-DGFMMA=PVN_XFMMA
PVN_QARITH:=-DGFMMA=PVN_QFMMA
PVN_CARITH:=-DHMUL=PVN_MULC -DHFMA=PVN_FMAC -DHFMMA=PVN_FMMAC
PVN_ZARITH:=-DHMUL=PVN_MULZ -DHFMA=PVN_FMAZ -DHFMMA=PVN_FMMAZ
PVN_WARITH:=-DHMUL=PVN_MULW -DHFMA=PVN_FMAW -DHFMMA=PVN_FMMAW
PVN_YARITH:=-DHMUL=PVN_MULY -DHFMA=PVN_FMAY -DHFMMA=PVN_FMMAY
endif # ?IEEE
ifeq ($(IEEE),3)
FCFLAGS += -DUSE_IEEE_INTRINSIC=$(IEEE)
PVN_SARITH:=-DGFMMA=PVN_SFMMA
PVN_DARITH:=-DGFMMA=PVN_DFMMA
PVN_XARITH:=-DGFMMA=PVN_XFMMA
PVN_QARITH:=-DGFMMA=PVN_QFMMA
PVN_CARITH:=-DHMUL=PVN_MULC -DHFMA=PVN_FMAC -DHFMMA=PVN_FMMAC
PVN_ZARITH:=-DHMUL=PVN_MULZ -DHFMA=PVN_FMAZ -DHFMMA=PVN_FMMAZ
PVN_WARITH:=-DHMUL=PVN_MULW -DHFMA=PVN_FMAW -DHFMMA=PVN_FMMAW
PVN_YARITH:=-DHMUL=PVN_MULY -DHFMA=PVN_FMAY -DHFMMA=PVN_FMMAY
endif # ?IEEE
ifeq ($(findstring ppc64,$(ARCH)),ppc64)
HAVE_FMA:=7
else # !ppc64*
ifeq ($(ARCH),x86_64)
ifeq ($(IEEE),0)
# HACK: speed up the extended precision routines by issuing MUL+ADD instead of calling fmal(3)
HAVE_FMA:=11
else # IEEE > 0
HAVE_FMA:=3
endif # ?IEEE
else # !x86_64
HAVE_FMA:=3
endif # ?x86_64
endif # ?ppc64*
FCFLAGS += -DBLAS_INT_KIND=$(INT) -DHAVE_FMA=$(HAVE_FMA)
FCFLAGS += $(PVN_CPPFLAGS)
LDFLAGS:=$(PVN_LDFLAGS) -L.. -leptmglib_$(INT)$(IEEE) -leplapack_$(INT)$(IEEE) -lepblas_$(INT)$(IEEE) $(PVN_LIBS)

MK += GNUmakefile
O:=../obj_$(INT)$(IEEE)
T:=../exe_$(INT)$(IEEE)
L:=../libepblas_$(INT)$(IEEE).a ../libeplapack_$(INT)$(IEEE).a ../libeptmglib_$(INT)$(IEEE).a

G=\
$(O)/isamax.o $(O)/idamax.o\
$(O)/sasum.o $(O)/dasum.o\
$(O)/saxpby.o $(O)/daxpby.o\
$(O)/saxpy.o $(O)/daxpy.o\
$(O)/scopy.o $(O)/dcopy.o\
$(O)/sdot.o $(O)/ddot.o\
$(O)/sgbmv.o $(O)/dgbmv.o\
$(O)/sgemm.o $(O)/dgemm.o\
$(O)/sgemmtr.o $(O)/dgemmtr.o\
$(O)/sgemv.o $(O)/dgemv.o\
$(O)/sger.o $(O)/dger.o\
$(O)/snrm2.o $(O)/dnrm2.o\
$(O)/srotg.o $(O)/drotg.o\
$(O)/sscal.o $(O)/dscal.o\
$(O)/stbmv.o $(O)/dtbmv.o\
$(O)/dsdot.o\
$(O)/sdsdot.o
ifeq ($(findstring $(REAL80),$(REAL_KINDS)),$(REAL80))
G += \
$(O)/ixamax.o\
$(O)/xasum.o\
$(O)/xaxpby.o\
$(O)/xaxpy.o\
$(O)/xcopy.o\
$(O)/xdot.o\
$(O)/xgbmv.o\
$(O)/xgemm.o\
$(O)/xgemmtr.o\
$(O)/xgemv.o\
$(O)/xger.o\
$(O)/xnrm2.o\
$(O)/xrotg.o\
$(O)/xscal.o\
$(O)/xtbmv.o\
$(O)/xsdot.o\
$(O)/xddot.o\
$(O)/qxdot.o\
$(O)/sxsdot.o\
$(O)/dxddot.o\
$(O)/xqxdot.o
endif # REAL80
ifeq ($(findstring $(REAL128),$(REAL_KINDS)),$(REAL128))
G += \
$(O)/iqamax.o\
$(O)/qasum.o\
$(O)/qaxpby.o\
$(O)/qaxpy.o\
$(O)/qcopy.o\
$(O)/qdot.o\
$(O)/qgbmv.o\
$(O)/qgemm.o\
$(O)/qgemmtr.o\
$(O)/qgemv.o\
$(O)/qger.o\
$(O)/qnrm2.o\
$(O)/qrotg.o\
$(O)/qscal.o\
$(O)/qtbmv.o\
$(O)/qddot.o\
$(O)/dqddot.o
endif # REAL128

H=\
$(O)/icamax.o $(O)/izamax.o\
$(O)/icmax2.o $(O)/izmax2.o\
$(O)/caxpby.o $(O)/zaxpby.o\
$(O)/caxpy.o $(O)/zaxpy.o\
$(O)/scabs1.o $(O)/dcabs1.o\
$(O)/scasum.o $(O)/dzasum.o\
$(O)/ccopy.o $(O)/zcopy.o\
$(O)/cdotc.o $(O)/zdotc.o\
$(O)/cdotu.o $(O)/zdotu.o\
$(O)/cgbmv.o $(O)/zgbmv.o\
$(O)/cgemm.o $(O)/zgemm.o\
$(O)/cgemmtr.o $(O)/zgemmtr.o\
$(O)/cgemv.o $(O)/zgemv.o\
$(O)/cgerc.o $(O)/zgerc.o\
$(O)/cgeru.o $(O)/zgeru.o\
$(O)/chbmv.o $(O)/zhbmv.o\
$(O)/chemm.o $(O)/zhemm.o\
$(O)/chemv.o $(O)/zhemv.o\
$(O)/cher.o $(O)/zher.o\
$(O)/cher2.o $(O)/zher2.o\
$(O)/cher2k.o $(O)/zher2k.o\
$(O)/cherk.o $(O)/zherk.o\
$(O)/chpmv.o $(O)/zhpmv.o\
$(O)/chpr.o $(O)/zhpr.o\
$(O)/chpr2.o $(O)/zhpr2.o\
$(O)/scnrm2.o $(O)/dznrm2.o\
$(O)/crotg.o $(O)/zrotg.o\
$(O)/cscal.o $(O)/zscal.o\
$(O)/csrot.o $(O)/zdrot.o\
$(O)/csscal.o $(O)/zdscal.o\
$(O)/cswap.o $(O)/zswap.o
ifeq ($(findstring $(REAL80),$(REAL_KINDS)),$(REAL80))
H += \
$(O)/iwamax.o\
$(O)/iwmax2.o\
$(O)/waxpby.o\
$(O)/waxpy.o\
$(O)/xcabs1.o\
$(O)/xwasum.o\
$(O)/wcopy.o\
$(O)/wdotc.o\
$(O)/wdotu.o\
$(O)/wgbmv.o\
$(O)/wgemm.o\
$(O)/wgemmtr.o\
$(O)/wgemv.o\
$(O)/wgerc.o\
$(O)/wgeru.o\
$(O)/whbmv.o\
$(O)/whemm.o\
$(O)/whemv.o\
$(O)/wher.o\
$(O)/wher2.o\
$(O)/wher2k.o\
$(O)/wherk.o\
$(O)/whpmv.o\
$(O)/whpr.o\
$(O)/whpr2.o\
$(O)/xwnrm2.o\
$(O)/wrotg.o\
$(O)/wscal.o\
$(O)/wxrot.o\
$(O)/wxscal.o\
$(O)/wswap.o
endif # REAL80
ifeq ($(findstring $(REAL128),$(REAL_KINDS)),$(REAL128))
H += \
$(O)/iyamax.o\
$(O)/iymax2.o\
$(O)/yaxpby.o\
$(O)/yaxpy.o\
$(O)/qcabs1.o\
$(O)/qyasum.o\
$(O)/ycopy.o\
$(O)/ydotc.o\
$(O)/ydotu.o\
$(O)/ygbmv.o\
$(O)/ygemm.o\
$(O)/ygemmtr.o\
$(O)/ygemv.o\
$(O)/ygerc.o\
$(O)/ygeru.o\
$(O)/yhbmv.o\
$(O)/yhemm.o\
$(O)/yhemv.o\
$(O)/yher.o\
$(O)/yher2.o\
$(O)/yher2k.o\
$(O)/yherk.o\
$(O)/yhpmv.o\
$(O)/yhpr.o\
$(O)/yhpr2.o\
$(O)/qynrm2.o\
$(O)/yrotg.o\
$(O)/yscal.o\
$(O)/yqrot.o\
$(O)/yqscal.o\
$(O)/yswap.o
endif # REAL128

F=\
$(O)/slamch.o $(O)/dlamch.o\
$(O)/sroundup_lwork.o $(O)/droundup_lwork.o\
$(O)/second.o $(O)/dsecnd.o\
$(O)/slacpy.o $(O)/dlacpy.o\
$(O)/clacpy.o $(O)/zlacpy.o\
$(O)/slaset.o $(O)/dlaset.o\
$(O)/claset.o $(O)/zlaset.o\
$(O)/slaruv.o $(O)/dlaruv.o\
$(O)/slarnv.o $(O)/dlarnv.o\
$(O)/clarnv.o $(O)/zlarnv.o
ifeq ($(findstring $(REAL80),$(REAL_KINDS)),$(REAL80))
F += \
$(O)/xlamch.o\
$(O)/xroundup_lwork.o\
$(O)/xsecnd.o\
$(O)/xlacpy.o $(O)/wlacpy.o\
$(O)/xlaset.o $(O)/wlaset.o\
$(O)/xlaruv.o\
$(O)/xlarnv.o $(O)/wlarnv.o
endif # REAL80
ifeq ($(findstring $(REAL128),$(REAL_KINDS)),$(REAL128))
F += \
$(O)/qlamch.o\
$(O)/qroundup_lwork.o\
$(O)/qsecnd.o\
$(O)/qlacpy.o $(O)/ylacpy.o\
$(O)/qlaset.o $(O)/ylaset.o\
$(O)/qlaruv.o\
$(O)/qlarnv.o $(O)/ylarnv.o
endif # REAL128

M=\
$(O)/slaran.o $(O)/dlaran.o\
$(O)/slarnd.o $(O)/dlarnd.o\
$(O)/clarnd.o $(O)/zlarnd.o
ifeq ($(findstring $(REAL80),$(REAL_KINDS)),$(REAL80))
M += \
$(O)/xlaran.o\
$(O)/xlarnd.o\
$(O)/wlarnd.o
endif # REAL80
ifeq ($(findstring $(REAL128),$(REAL_KINDS)),$(REAL128))
M += \
$(O)/qlaran.o\
$(O)/qlarnd.o\
$(O)/ylarnd.o
endif # REAL128

E=$(T)/txerbla.exe\
$(T)/tslamch.exe $(T)/tdlamch.exe\
$(T)/tsecond.exe $(T)/tdsecnd.exe\
$(T)/tsnrm2.exe $(T)/tdnrm2.exe\
$(T)/ticmax2.exe $(T)/tizmax2.exe\
$(T)/tsrotg.exe $(T)/tdrotg.exe\
$(T)/tcrotg.exe $(T)/tzrotg.exe
ifeq ($(findstring $(REAL80),$(REAL_KINDS)),$(REAL80))
E += \
$(T)/txsecnd.exe\
$(T)/txlamch.exe\
$(T)/txnrm2.exe\
$(T)/tiwmax2.exe\
$(T)/txrotg.exe\
$(T)/twrotg.exe
endif # REAL80
ifeq ($(findstring $(REAL128),$(REAL_KINDS)),$(REAL128))
E += \
$(T)/tqsecnd.exe\
$(T)/tqlamch.exe\
$(T)/tqnrm2.exe\
$(T)/tiymax2.exe\
$(T)/tqrotg.exe\
$(T)/tyrotg.exe
endif # REAL128

.PHONY: all help dirs test clean

all: dirs $(L) $(E)

help:
	@echo "$(MAKE) [LIBPVN=../../libpvn] [INT=$(INT32)|$(INT64)] [IEEE=0|1|2|3] [all|help|test|clean]"

dirs:
	@echo "ARCH=$(ARCH)"
	@echo "LIBPVN=$(LIBPVN)"
	@echo "INT=$(INT)"
	@echo "IEEE=$(IEEE)"
	@echo "REAL_KINDS=$(REAL_KINDS)"
	@echo "HAVE_FMA=$(HAVE_FMA)"
	@mkdir -pv $(O)
	@mkdir -pv $(T)

test: all
	@for I in $(E); do echo $$I; $$I; done

../libepblas_$(INT)$(IEEE).a: $(G) $(H) $(O)/lsame.o $(O)/xerbla.o $(O)/xerbla_array.o $(O)/xerrno.o $(O)/iblaver.o
	$(AR) $(ARFLAGS) $@ $^

../libeplapack_$(INT)$(IEEE).a: $(F) $(O)/lsamen.o
	$(AR) $(ARFLAGS) $@ $^

../libeptmglib_$(INT)$(IEEE).a: $(M)
	$(AR) $(ARFLAGS) $@ $^

$(T)/txerbla.exe: txerbla.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) $< -o $@ $(LDFLAGS)

$(T)/tslamch.exe: tglamch.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGLAMCH=SLAMCH $< -o $@ $(LDFLAGS)
$(T)/tdlamch.exe: tglamch.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGLAMCH=DLAMCH $< -o $@ $(LDFLAGS)
$(T)/txlamch.exe: tglamch.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGLAMCH=XLAMCH $< -o $@ $(LDFLAGS)
$(T)/tqlamch.exe: tglamch.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGLAMCH=QLAMCH $< -o $@ $(LDFLAGS)

$(T)/tsecond.exe: tgsecnd.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGSECND=SECOND $< -o $@ $(LDFLAGS)
$(T)/tdsecnd.exe: tgsecnd.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGSECND=DSECND $< -o $@ $(LDFLAGS)
$(T)/txsecnd.exe: tgsecnd.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGSECND=XSECND $< -o $@ $(LDFLAGS)
$(T)/tqsecnd.exe: tgsecnd.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGSECND=QSECND $< -o $@ $(LDFLAGS)

$(T)/tsnrm2.exe: tgnrm2.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGNRM2=SNRM2 $< -o $@ $(LDFLAGS)
$(T)/tdnrm2.exe: tgnrm2.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGNRM2=DNRM2 $< -o $@ $(LDFLAGS)
$(T)/txnrm2.exe: tgnrm2.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGNRM2=XNRM2 $< -o $@ $(LDFLAGS)
$(T)/tqnrm2.exe: tgnrm2.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGNRM2=QNRM2 $< -o $@ $(LDFLAGS)

$(T)/ticmax2.exe: tihmax2.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DIHAMAX=ICAMAX -DIHMAX2=ICMAX2 $< -o $@ $(LDFLAGS)
$(T)/tizmax2.exe: tihmax2.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DIHAMAX=IZAMAX -DIHMAX2=IZMAX2 $< -o $@ $(LDFLAGS)
$(T)/tiwmax2.exe: tihmax2.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DIHAMAX=IWAMAX -DIHMAX2=IWMAX2 $< -o $@ $(LDFLAGS)
$(T)/tiymax2.exe: tihmax2.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DIHAMAX=IYAMAX -DIHMAX2=IYMAX2 $< -o $@ $(LDFLAGS)

$(T)/tsrotg.exe: tgrotg.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGROTG=SROTG $< -o $@ $(LDFLAGS)
$(T)/tdrotg.exe: tgrotg.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGROTG=DROTG $< -o $@ $(LDFLAGS)
$(T)/txrotg.exe: tgrotg.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGROTG=XROTG $< -o $@ $(LDFLAGS)
$(T)/tqrotg.exe: tgrotg.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGROTG=QROTG $< -o $@ $(LDFLAGS)

$(T)/tcrotg.exe: throtg.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHROTG=CROTG $< -o $@ $(LDFLAGS)
$(T)/tzrotg.exe: throtg.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHROTG=ZROTG $< -o $@ $(LDFLAGS)
$(T)/twrotg.exe: throtg.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHROTG=WROTG $< -o $@ $(LDFLAGS)
$(T)/tyrotg.exe: throtg.F90 $(L) $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHROTG=YROTG $< -o $@ $(LDFLAGS)

$(O)/slaran.o: glaran.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGLARAN=SLARAN -c $< -o $@
$(O)/dlaran.o: glaran.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGLARAN=DLARAN -c $< -o $@
$(O)/xlaran.o: glaran.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGLARAN=XLARAN -c $< -o $@
$(O)/qlaran.o: glaran.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGLARAN=QLARAN -c $< -o $@

$(O)/slarnd.o: glarnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGLARND=SLARND -DGLARAN=SLARAN -c $< -o $@
$(O)/dlarnd.o: glarnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGLARND=DLARND -DGLARAN=DLARAN -c $< -o $@
$(O)/xlarnd.o: glarnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGLARND=XLARND -DGLARAN=XLARAN -c $< -o $@
$(O)/qlarnd.o: glarnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGLARND=QLARND -DGLARAN=QLARAN -c $< -o $@

$(O)/clarnd.o: hlarnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHLARND=CLARND -DGLARAN=SLARAN -c $< -o $@
$(O)/zlarnd.o: hlarnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHLARND=ZLARND -DGLARAN=DLARAN -c $< -o $@
$(O)/wlarnd.o: hlarnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHLARND=WLARND -DGLARAN=XLARAN -c $< -o $@
$(O)/ylarnd.o: hlarnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHLARND=YLARND -DGLARAN=QLARAN -c $< -o $@

$(O)/lsamen.o: lsamen.F90 $(MK)
	$(FC) $(FCFLAGS) -c $< -o $@

$(O)/slamch.o: glamch.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGLAMCH=SLAMCH -c $< -o $@
$(O)/dlamch.o: glamch.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGLAMCH=DLAMCH -c $< -o $@
$(O)/xlamch.o: glamch.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGLAMCH=XLAMCH -c $< -o $@
$(O)/qlamch.o: glamch.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGLAMCH=QLAMCH -c $< -o $@

$(O)/second.o: gsecnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGSECND=SECOND -c $< -o $@
$(O)/dsecnd.o: gsecnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGSECND=DSECND -c $< -o $@
$(O)/xsecnd.o: gsecnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGSECND=XSECND -c $< -o $@
$(O)/qsecnd.o: gsecnd.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGSECND=QSECND -c $< -o $@

$(O)/sroundup_lwork.o: groundup_lwork.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGROUNDUP_LWORK=SROUNDUP_LWORK -c $< -o $@
$(O)/droundup_lwork.o: groundup_lwork.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGROUNDUP_LWORK=DROUNDUP_LWORK -c $< -o $@
$(O)/xroundup_lwork.o: groundup_lwork.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGROUNDUP_LWORK=XROUNDUP_LWORK -c $< -o $@
$(O)/qroundup_lwork.o: groundup_lwork.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGROUNDUP_LWORK=QROUNDUP_LWORK -c $< -o $@

$(O)/slacpy.o: glacpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGLACPY=SLACPY -c $< -o $@
$(O)/dlacpy.o: glacpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGLACPY=DLACPY -c $< -o $@
$(O)/xlacpy.o: glacpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGLACPY=XLACPY -c $< -o $@
$(O)/qlacpy.o: glacpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGLACPY=QLACPY -c $< -o $@

$(O)/clacpy.o: hlacpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHLACPY=CLACPY -c $< -o $@
$(O)/zlacpy.o: hlacpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHLACPY=ZLACPY -c $< -o $@
$(O)/wlacpy.o: hlacpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHLACPY=WLACPY -c $< -o $@
$(O)/ylacpy.o: hlacpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHLACPY=YLACPY -c $< -o $@

$(O)/slaset.o: glaset.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGLASET=SLASET -c $< -o $@
$(O)/dlaset.o: glaset.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGLASET=DLASET -c $< -o $@
$(O)/xlaset.o: glaset.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGLASET=XLASET -c $< -o $@
$(O)/qlaset.o: glaset.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGLASET=QLASET -c $< -o $@

$(O)/claset.o: hlaset.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHLASET=CLASET -c $< -o $@
$(O)/zlaset.o: hlaset.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHLASET=ZLASET -c $< -o $@
$(O)/wlaset.o: hlaset.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHLASET=WLASET -c $< -o $@
$(O)/ylaset.o: hlaset.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHLASET=YLASET -c $< -o $@

$(O)/slaruv.o: glaruv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGLARUV=SLARUV -c $< -o $@
$(O)/dlaruv.o: glaruv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGLARUV=DLARUV -c $< -o $@
$(O)/xlaruv.o: glaruv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGLARUV=XLARUV -c $< -o $@
$(O)/qlaruv.o: glaruv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGLARUV=QLARUV -c $< -o $@

$(O)/slarnv.o: glarnv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGLARNV=SLARNV -DGLARUV=SLARUV -c $< -o $@
$(O)/dlarnv.o: glarnv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGLARNV=DLARNV -DGLARUV=DLARUV -c $< -o $@
$(O)/xlarnv.o: glarnv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGLARNV=XLARNV -DGLARUV=XLARUV -c $< -o $@
$(O)/qlarnv.o: glarnv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGLARNV=QLARNV -DGLARUV=QLARUV -c $< -o $@

$(O)/clarnv.o: hlarnv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHLARNV=CLARNV -DGLARUV=SLARUV -c $< -o $@
$(O)/zlarnv.o: hlarnv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHLARNV=ZLARNV -DGLARUV=DLARUV -c $< -o $@
$(O)/wlarnv.o: hlarnv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHLARNV=WLARNV -DGLARUV=XLARUV -c $< -o $@
$(O)/ylarnv.o: hlarnv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHLARNV=YLARNV -DGLARUV=QLARUV -c $< -o $@

$(O)/lsame.o: lsame.F90 $(MK)
	$(FC) $(FCFLAGS) -c $< -o $@
$(O)/xerbla.o: xerbla.F90 $(MK)
	$(FC) $(FCFLAGS) -c $< -o $@
$(O)/xerbla_array.o: xerbla_array.F90 $(MK)
	$(FC) $(FCFLAGS) -c $< -o $@
$(O)/xerrno.o: xerrno.F90 $(MK)
	$(FC) $(FCFLAGS) -c $< -o $@
$(O)/iblaver.o: iblaver.F90 $(MK)
	$(FC) $(FCFLAGS) -c $< -o $@

$(O)/isamax.o: igamax.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DIGAMAX=ISAMAX -c $< -o $@
$(O)/idamax.o: igamax.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DIGAMAX=IDAMAX -c $< -o $@
$(O)/ixamax.o: igamax.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DIGAMAX=IXAMAX -c $< -o $@
$(O)/iqamax.o: igamax.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DIGAMAX=IQAMAX -c $< -o $@

$(O)/sasum.o: gasum.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGASUM=SASUM -c $< -o $@
$(O)/dasum.o: gasum.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGASUM=DASUM -c $< -o $@
$(O)/xasum.o: gasum.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGASUM=XASUM -c $< -o $@
$(O)/qasum.o: gasum.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGASUM=QASUM -c $< -o $@

$(O)/saxpby.o: gaxpby.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGAXPBY=SAXPBY $(PVN_SARITH) -c $< -o $@
$(O)/daxpby.o: gaxpby.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGAXPBY=DAXPBY $(PVN_DARITH) -c $< -o $@
$(O)/xaxpby.o: gaxpby.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGAXPBY=XAXPBY $(PVN_XARITH) -c $< -o $@
$(O)/qaxpby.o: gaxpby.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGAXPBY=QAXPBY $(PVN_QARITH) -c $< -o $@

$(O)/saxpy.o: gaxpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGAXPY=SAXPY -c $< -o $@
$(O)/daxpy.o: gaxpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGAXPY=DAXPY -c $< -o $@
$(O)/xaxpy.o: gaxpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGAXPY=XAXPY -c $< -o $@
$(O)/qaxpy.o: gaxpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGAXPY=QAXPY -c $< -o $@

$(O)/scopy.o: gcopy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGCOPY=SCOPY -c $< -o $@
$(O)/dcopy.o: gcopy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGCOPY=DCOPY -c $< -o $@
$(O)/xcopy.o: gcopy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGCOPY=XCOPY -c $< -o $@
$(O)/qcopy.o: gcopy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGCOPY=QCOPY -c $< -o $@

$(O)/sdot.o: gdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGDOT=SDOT -c $< -o $@
$(O)/ddot.o: gdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGDOT=DDOT -c $< -o $@
$(O)/xdot.o: gdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGDOT=XDOT -c $< -o $@
$(O)/qdot.o: gdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGDOT=QDOT -c $< -o $@

$(O)/sgbmv.o: ggbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGGBMV=SGBMV -c $< -o $@
$(O)/dgbmv.o: ggbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGGBMV=DGBMV -c $< -o $@
$(O)/xgbmv.o: ggbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGGBMV=XGBMV -c $< -o $@
$(O)/qgbmv.o: ggbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGGBMV=QGBMV -c $< -o $@

$(O)/sgemm.o: ggemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGGEMM=SGEMM $(PVN_SARITH) -c $< -o $@
$(O)/dgemm.o: ggemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGGEMM=DGEMM $(PVN_DARITH) -c $< -o $@
$(O)/xgemm.o: ggemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGGEMM=XGEMM $(PVN_XARITH) -c $< -o $@
$(O)/qgemm.o: ggemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGGEMM=QGEMM $(PVN_QARITH) -c $< -o $@

$(O)/sgemmtr.o: ggemmtr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGGEMMTR=SGEMMTR $(PVN_SARITH) -c $< -o $@
$(O)/dgemmtr.o: ggemmtr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGGEMMTR=DGEMMTR $(PVN_DARITH) -c $< -o $@
$(O)/xgemmtr.o: ggemmtr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGGEMMTR=XGEMMTR $(PVN_XARITH) -c $< -o $@
$(O)/qgemmtr.o: ggemmtr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGGEMMTR=QGEMMTR $(PVN_QARITH) -c $< -o $@

$(O)/sgemv.o: ggemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGGEMV=SGEMV -c $< -o $@
$(O)/dgemv.o: ggemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGGEMV=DGEMV -c $< -o $@
$(O)/xgemv.o: ggemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGGEMV=XGEMV -c $< -o $@
$(O)/qgemv.o: ggemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGGEMV=QGEMV -c $< -o $@

$(O)/sger.o: gger.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGGER=SGER -c $< -o $@
$(O)/dger.o: gger.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGGER=DGER -c $< -o $@
$(O)/xger.o: gger.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGGER=XGER -c $< -o $@
$(O)/qger.o: gger.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGGER=QGER -c $< -o $@

$(O)/snrm2.o: gnrm2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGNRM2=SNRM2 -c $< -o $@
$(O)/dnrm2.o: gnrm2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGNRM2=DNRM2 -c $< -o $@
$(O)/xnrm2.o: gnrm2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGNRM2=XNRM2 -c $< -o $@
$(O)/qnrm2.o: gnrm2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGNRM2=QNRM2 -c $< -o $@

$(O)/srotg.o: grotg.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGROTG=SROTG -c $< -o $@
$(O)/drotg.o: grotg.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGROTG=DROTG -c $< -o $@
$(O)/xrotg.o: grotg.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGROTG=XROTG -c $< -o $@
$(O)/qrotg.o: grotg.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGROTG=QROTG -c $< -o $@

$(O)/sscal.o: gscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGSCAL=SSCAL -c $< -o $@
$(O)/dscal.o: gscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGSCAL=DSCAL -c $< -o $@
$(O)/xscal.o: gscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGSCAL=XSCAL -c $< -o $@
$(O)/qscal.o: gscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGSCAL=QSCAL -c $< -o $@

$(O)/stbmv.o: gtbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGTBMV=STBMV -c $< -o $@
$(O)/dtbmv.o: gtbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGTBMV=DTBMV -c $< -o $@
$(O)/xtbmv.o: gtbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGTBMV=XTBMV -c $< -o $@
$(O)/qtbmv.o: gtbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGTBMV=QTBMV -c $< -o $@

$(O)/dsdot.o: gfdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DBLAS_REAL_KIND2=$(REAL64) -DGFDOT=DSDOT -c $< -o $@
$(O)/xsdot.o: gfdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DBLAS_REAL_KIND2=$(REAL80) -DGFDOT=XSDOT -c $< -o $@
$(O)/xddot.o: gfdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DBLAS_REAL_KIND2=$(REAL80) -DGFDOT=XDDOT -c $< -o $@
$(O)/qddot.o: gfdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DBLAS_REAL_KIND2=$(REAL128) -DGFDOT=QDDOT -c $< -o $@
$(O)/qxdot.o: gfdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DBLAS_REAL_KIND2=$(REAL128) -DGFDOT=QXDOT -c $< -o $@

$(O)/sdsdot.o: fgfdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DBLAS_REAL_KIND2=$(REAL64) -DFGFDOT=SDSDOT -c $< -o $@
$(O)/sxsdot.o: fgfdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DBLAS_REAL_KIND2=$(REAL80) -DFGFDOT=SXSDOT -c $< -o $@
$(O)/dxddot.o: fgfdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DBLAS_REAL_KIND2=$(REAL80) -DFGFDOT=DXDDOT -c $< -o $@
$(O)/dqddot.o: fgfdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DBLAS_REAL_KIND2=$(REAL128) -DFGFDOT=DQDDOT -c $< -o $@
$(O)/xqxdot.o: fgfdot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DBLAS_REAL_KIND2=$(REAL128) -DFGFDOT=XQXDOT -c $< -o $@

$(O)/icamax.o: ihamax.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DIHAMAX=ICAMAX -c $< -o $@
$(O)/izamax.o: ihamax.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DIHAMAX=IZAMAX -c $< -o $@
$(O)/iwamax.o: ihamax.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DIHAMAX=IWAMAX -c $< -o $@
$(O)/iyamax.o: ihamax.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DIHAMAX=IYAMAX -c $< -o $@

$(O)/icmax2.o: ihmax2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DIHMAX2=ICMAX2 -c $< -o $@
$(O)/izmax2.o: ihmax2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DIHMAX2=IZMAX2 -c $< -o $@
$(O)/iwmax2.o: ihmax2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DIHMAX2=IWMAX2 -c $< -o $@
$(O)/iymax2.o: ihmax2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DIHMAX2=IYMAX2 -c $< -o $@

$(O)/caxpby.o: haxpby.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHAXPBY=CAXPBY $(PVN_CARITH) -c $< -o $@
$(O)/zaxpby.o: haxpby.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHAXPBY=ZAXPBY $(PVN_ZARITH) -c $< -o $@
$(O)/waxpby.o: haxpby.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHAXPBY=WAXPBY $(PVN_WARITH) -c $< -o $@
$(O)/yaxpby.o: haxpby.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHAXPBY=YAXPBY $(PVN_YARITH) -c $< -o $@

$(O)/caxpy.o: haxpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHAXPY=CAXPY $(PVN_CARITH) -c $< -o $@
$(O)/zaxpy.o: haxpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHAXPY=ZAXPY $(PVN_ZARITH) -c $< -o $@
$(O)/waxpy.o: haxpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHAXPY=WAXPY $(PVN_WARITH) -c $< -o $@
$(O)/yaxpy.o: haxpy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHAXPY=YAXPY $(PVN_YARITH) -c $< -o $@

$(O)/scabs1.o: gcabs1.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGCABS1=SCABS1 -c $< -o $@
$(O)/dcabs1.o: gcabs1.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGCABS1=DCABS1 -c $< -o $@
$(O)/xcabs1.o: gcabs1.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGCABS1=XCABS1 -c $< -o $@
$(O)/qcabs1.o: gcabs1.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGCABS1=QCABS1 -c $< -o $@

$(O)/scasum.o: ghasum.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGHASUM=SCASUM -c $< -o $@
$(O)/dzasum.o: ghasum.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGHASUM=DZASUM -c $< -o $@
$(O)/xwasum.o: ghasum.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGHASUM=XWASUM -c $< -o $@
$(O)/qyasum.o: ghasum.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGHASUM=QYASUM -c $< -o $@

$(O)/ccopy.o: hcopy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHCOPY=CCOPY -c $< -o $@
$(O)/zcopy.o: hcopy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHCOPY=ZCOPY -c $< -o $@
$(O)/wcopy.o: hcopy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHCOPY=WCOPY -c $< -o $@
$(O)/ycopy.o: hcopy.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHCOPY=YCOPY -c $< -o $@

$(O)/cdotc.o: hdotc.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHDOTC=CDOTC $(PVN_CARITH) -c $< -o $@
$(O)/zdotc.o: hdotc.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHDOTC=ZDOTC $(PVN_ZARITH) -c $< -o $@
$(O)/wdotc.o: hdotc.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHDOTC=WDOTC $(PVN_WARITH)  -c $< -o $@
$(O)/ydotc.o: hdotc.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHDOTC=YDOTC $(PVN_YARITH) -c $< -o $@

$(O)/cdotu.o: hdotu.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHDOTU=CDOTU $(PVN_CARITH) -c $< -o $@
$(O)/zdotu.o: hdotu.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHDOTU=ZDOTU $(PVN_ZARITH) -c $< -o $@
$(O)/wdotu.o: hdotu.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHDOTU=WDOTU $(PVN_WARITH) -c $< -o $@
$(O)/ydotu.o: hdotu.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHDOTU=YDOTU $(PVN_YARITH) -c $< -o $@

$(O)/cgbmv.o: hgbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHGBMV=CGBMV $(PVN_CARITH) -c $< -o $@
$(O)/zgbmv.o: hgbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHGBMV=ZGBMV $(PVN_ZARITH) -c $< -o $@
$(O)/wgbmv.o: hgbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHGBMV=WGBMV $(PVN_WARITH) -c $< -o $@
$(O)/ygbmv.o: hgbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHGBMV=YGBMV $(PVN_YARITH) -c $< -o $@

$(O)/cgemm.o: hgemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHGEMM=CGEMM $(PVN_CARITH) -c $< -o $@
$(O)/zgemm.o: hgemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHGEMM=ZGEMM $(PVN_ZARITH) -c $< -o $@
$(O)/wgemm.o: hgemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHGEMM=WGEMM $(PVN_WARITH) -c $< -o $@
$(O)/ygemm.o: hgemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHGEMM=YGEMM $(PVN_YARITH) -c $< -o $@

$(O)/cgemmtr.o: hgemmtr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHGEMMTR=CGEMMTR $(PVN_CARITH) -c $< -o $@
$(O)/zgemmtr.o: hgemmtr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHGEMMTR=ZGEMMTR $(PVN_ZARITH) -c $< -o $@
$(O)/wgemmtr.o: hgemmtr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHGEMMTR=WGEMMTR $(PVN_WARITH) -c $< -o $@
$(O)/ygemmtr.o: hgemmtr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHGEMMTR=YGEMMTR $(PVN_YARITH) -c $< -o $@

$(O)/cgemv.o: hgemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHGEMV=CGEMV $(PVN_CARITH) -c $< -o $@
$(O)/zgemv.o: hgemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHGEMV=ZGEMV $(PVN_ZARITH) -c $< -o $@
$(O)/wgemv.o: hgemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHGEMV=WGEMV $(PVN_WARITH) -c $< -o $@
$(O)/ygemv.o: hgemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHGEMV=YGEMV $(PVN_YARITH) -c $< -o $@

$(O)/cgerc.o: hgerc.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHGERC=CGERC $(PVN_CARITH) -c $< -o $@
$(O)/zgerc.o: hgerc.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHGERC=ZGERC $(PVN_ZARITH) -c $< -o $@
$(O)/wgerc.o: hgerc.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHGERC=WGERC $(PVN_WARITH) -c $< -o $@
$(O)/ygerc.o: hgerc.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHGERC=YGERC $(PVN_YARITH) -c $< -o $@

$(O)/cgeru.o: hgeru.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHGERU=CGERU $(PVN_CARITH) -c $< -o $@
$(O)/zgeru.o: hgeru.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHGERU=ZGERU $(PVN_ZARITH) -c $< -o $@
$(O)/wgeru.o: hgeru.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHGERU=WGERU $(PVN_WARITH) -c $< -o $@
$(O)/ygeru.o: hgeru.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHGERU=YGERU $(PVN_YARITH) -c $< -o $@

$(O)/chbmv.o: hhbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHHBMV=CHBMV $(PVN_CARITH) -c $< -o $@
$(O)/zhbmv.o: hhbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHHBMV=ZHBMV $(PVN_ZARITH) -c $< -o $@
$(O)/whbmv.o: hhbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHHBMV=WHBMV $(PVN_WARITH) -c $< -o $@
$(O)/yhbmv.o: hhbmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHHBMV=YHBMV $(PVN_YARITH) -c $< -o $@

$(O)/chemm.o: hhemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHHEMM=CHEMM $(PVN_CARITH) -c $< -o $@
$(O)/zhemm.o: hhemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHHEMM=ZHEMM $(PVN_ZARITH) -c $< -o $@
$(O)/whemm.o: hhemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHHEMM=WHEMM $(PVN_WARITH) -c $< -o $@
$(O)/yhemm.o: hhemm.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHHEMM=YHEMM $(PVN_YARITH) -c $< -o $@

$(O)/chemv.o: hhemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHHEMV=CHEMV $(PVN_CARITH) -c $< -o $@
$(O)/zhemv.o: hhemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHHEMV=ZHEMV $(PVN_ZARITH) -c $< -o $@
$(O)/whemv.o: hhemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHHEMV=WHEMV $(PVN_WARITH) -c $< -o $@
$(O)/yhemv.o: hhemv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHHEMV=YHEMV $(PVN_YARITH) -c $< -o $@

$(O)/cher.o: hher.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHHER=CHER $(PVN_CARITH) -c $< -o $@
$(O)/zher.o: hher.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHHER=ZHER $(PVN_ZARITH) -c $< -o $@
$(O)/wher.o: hher.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHHER=WHER $(PVN_WARITH) -c $< -o $@
$(O)/yher.o: hher.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHHER=YHER $(PVN_YARITH) -c $< -o $@

$(O)/cher2.o: hher2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHHER2=CHER2 $(PVN_CARITH) -c $< -o $@
$(O)/zher2.o: hher2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHHER2=ZHER2 $(PVN_ZARITH) -c $< -o $@
$(O)/wher2.o: hher2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHHER2=WHER2 $(PVN_WARITH) -c $< -o $@
$(O)/yher2.o: hher2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHHER2=YHER2 $(PVN_YARITH) -c $< -o $@

$(O)/cher2k.o: hher2k.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHHER2K=CHER2K $(PVN_CARITH) -c $< -o $@
$(O)/zher2k.o: hher2k.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHHER2K=ZHER2K $(PVN_ZARITH) -c $< -o $@
$(O)/wher2k.o: hher2k.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHHER2K=WHER2K $(PVN_WARITH) -c $< -o $@
$(O)/yher2k.o: hher2k.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHHER2K=YHER2K $(PVN_YARITH) -c $< -o $@

$(O)/cherk.o: hherk.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHHERK=CHERK $(PVN_CARITH) $(PVN_SARITH) -c $< -o $@
$(O)/zherk.o: hherk.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHHERK=ZHERK $(PVN_ZARITH) $(PVN_DARITH) -c $< -o $@
$(O)/wherk.o: hherk.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHHERK=WHERK $(PVN_WARITH) $(PVN_XARITH) -c $< -o $@
$(O)/yherk.o: hherk.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHHERK=YHERK $(PVN_YARITH) $(PVN_QARITH) -c $< -o $@

$(O)/chpmv.o: hhpmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHHPMV=CHPMV $(PVN_CARITH) -c $< -o $@
$(O)/zhpmv.o: hhpmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHHPMV=ZHPMV $(PVN_ZARITH) -c $< -o $@
$(O)/whpmv.o: hhpmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHHPMV=WHPMV $(PVN_WARITH) -c $< -o $@
$(O)/yhpmv.o: hhpmv.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHHPMV=YHPMV $(PVN_YARITH) -c $< -o $@

$(O)/chpr.o: hhpr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHHPR=CHPR $(PVN_CARITH) -c $< -o $@
$(O)/zhpr.o: hhpr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHHPR=ZHPR $(PVN_ZARITH) -c $< -o $@
$(O)/whpr.o: hhpr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHHPR=WHPR $(PVN_WARITH) -c $< -o $@
$(O)/yhpr.o: hhpr.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHHPR=YHPR $(PVN_YARITH) -c $< -o $@

$(O)/chpr2.o: hhpr2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHHPR2=CHPR2 $(PVN_CARITH) -c $< -o $@
$(O)/zhpr2.o: hhpr2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHHPR2=ZHPR2 $(PVN_ZARITH) -c $< -o $@
$(O)/whpr2.o: hhpr2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHHPR2=WHPR2 $(PVN_WARITH) -c $< -o $@
$(O)/yhpr2.o: hhpr2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHHPR2=YHPR2 $(PVN_YARITH) -c $< -o $@

$(O)/scnrm2.o: ghnrm2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DGHNRM2=SCNRM2 -c $< -o $@
$(O)/dznrm2.o: ghnrm2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DGHNRM2=DZNRM2 -c $< -o $@
$(O)/xwnrm2.o: ghnrm2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DGHNRM2=XWNRM2 -c $< -o $@
$(O)/qynrm2.o: ghnrm2.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DGHNRM2=QYNRM2 -c $< -o $@

$(O)/crotg.o: hrotg.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHROTG=CROTG $(PVN_CARITH) -c $< -o $@
$(O)/zrotg.o: hrotg.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHROTG=ZROTG $(PVN_ZARITH) -c $< -o $@
$(O)/wrotg.o: hrotg.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHROTG=WROTG $(PVN_WARITH) -c $< -o $@
$(O)/yrotg.o: hrotg.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHROTG=YROTG $(PVN_YARITH) -c $< -o $@

$(O)/cscal.o: hscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHSCAL=CSCAL $(PVN_CARITH) -c $< -o $@
$(O)/zscal.o: hscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHSCAL=ZSCAL $(PVN_ZARITH) -c $< -o $@
$(O)/wscal.o: hscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHSCAL=WSCAL $(PVN_WARITH) -c $< -o $@
$(O)/yscal.o: hscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHSCAL=YSCAL $(PVN_YARITH) -c $< -o $@

$(O)/csrot.o: hgrot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHGROT=CSROT $(PVN_SARITH) -c $< -o $@
$(O)/zdrot.o: hgrot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHGROT=ZDROT $(PVN_DARITH) -c $< -o $@
$(O)/wxrot.o: hgrot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHGROT=WXROT $(PVN_XARITH) -c $< -o $@
$(O)/yqrot.o: hgrot.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHGROT=YQROT $(PVN_QARITH) -c $< -o $@

$(O)/csscal.o: hgscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHGSCAL=CSSCAL -c $< -o $@
$(O)/zdscal.o: hgscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHGSCAL=ZDSCAL -c $< -o $@
$(O)/wxscal.o: hgscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHGSCAL=WXSCAL -c $< -o $@
$(O)/yqscal.o: hgscal.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHGSCAL=YQSCAL -c $< -o $@

$(O)/cswap.o: hswap.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL32) -DHSWAP=CSWAP -c $< -o $@
$(O)/zswap.o: hswap.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL64) -DHSWAP=ZSWAP -c $< -o $@
$(O)/wswap.o: hswap.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL80) -DHSWAP=WSWAP -c $< -o $@
$(O)/yswap.o: hswap.F90 $(MK)
	$(FC) $(FCFLAGS) -DBLAS_REAL_KIND=$(REAL128) -DHSWAP=YSWAP -c $< -o $@

clean:
	@-rm -fv $(L)
	@-rm -rfv $(T)
	@-rm -rfv $(O)
