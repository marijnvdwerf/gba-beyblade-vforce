#ifndef _ICONMENU_H
#define _ICONMENU_H

#include "common.h"

extern const unk8 Str_8729398[];

#if DEBUG
void newIconMenu(FrontendMenu*, const FrontendMenuData*);
#else
void newIconMenu(FrontendMenu*, const FrontendMenuData*, unk32);
#endif
void sub_8050C18(FrontendMenu*);
void sub_8050DF8(FrontendMenu*, s32);
void sub_8050E80(FrontendMenu*);
void sub_8050F0C(FrontendMenu*);
void sub_8050F98(FrontendMenu*);
void sub_8050FEC(FrontendMenu*, unk32);
void sub_8051028(FrontendMenu*);
void sub_8050FC8(FrontendMenu*);
void sub_8050FE8(FrontendMenu*, unk32);

#endif
