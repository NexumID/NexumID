.class public final Li0/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr0/o;


# static fields
.field public static final A:Ljava/util/regex/Pattern;

.field public static final B:Ljava/util/regex/Pattern;

.field public static final C:Ljava/util/regex/Pattern;

.field public static final D:Ljava/util/regex/Pattern;

.field public static final E:Ljava/util/regex/Pattern;

.field public static final F:Ljava/util/regex/Pattern;

.field public static final G:Ljava/util/regex/Pattern;

.field public static final H:Ljava/util/regex/Pattern;

.field public static final I:Ljava/util/regex/Pattern;

.field public static final J:Ljava/util/regex/Pattern;

.field public static final K:Ljava/util/regex/Pattern;

.field public static final L:Ljava/util/regex/Pattern;

.field public static final M:Ljava/util/regex/Pattern;

.field public static final N:Ljava/util/regex/Pattern;

.field public static final O:Ljava/util/regex/Pattern;

.field public static final P:Ljava/util/regex/Pattern;

.field public static final Q:Ljava/util/regex/Pattern;

.field public static final R:Ljava/util/regex/Pattern;

.field public static final S:Ljava/util/regex/Pattern;

.field public static final T:Ljava/util/regex/Pattern;

.field public static final U:Ljava/util/regex/Pattern;

.field public static final V:Ljava/util/regex/Pattern;

.field public static final W:Ljava/util/regex/Pattern;

.field public static final X:Ljava/util/regex/Pattern;

.field public static final Y:Ljava/util/regex/Pattern;

.field public static final Z:Ljava/util/regex/Pattern;

.field public static final a0:Ljava/util/regex/Pattern;

.field public static final b0:Ljava/util/regex/Pattern;

.field public static final c0:Ljava/util/regex/Pattern;

.field public static final d0:Ljava/util/regex/Pattern;

.field public static final e0:Ljava/util/regex/Pattern;

.field public static final f0:Ljava/util/regex/Pattern;

.field public static final g0:Ljava/util/regex/Pattern;

.field public static final h0:Ljava/util/regex/Pattern;

.field public static final i:Ljava/util/regex/Pattern;

.field public static final j:Ljava/util/regex/Pattern;

.field public static final k:Ljava/util/regex/Pattern;

.field public static final l:Ljava/util/regex/Pattern;

.field public static final m:Ljava/util/regex/Pattern;

.field public static final n:Ljava/util/regex/Pattern;

.field public static final o:Ljava/util/regex/Pattern;

.field public static final p:Ljava/util/regex/Pattern;

.field public static final q:Ljava/util/regex/Pattern;

.field public static final r:Ljava/util/regex/Pattern;

.field public static final s:Ljava/util/regex/Pattern;

.field public static final t:Ljava/util/regex/Pattern;

.field public static final u:Ljava/util/regex/Pattern;

.field public static final v:Ljava/util/regex/Pattern;

.field public static final w:Ljava/util/regex/Pattern;

.field public static final x:Ljava/util/regex/Pattern;

.field public static final y:Ljava/util/regex/Pattern;

.field public static final z:Ljava/util/regex/Pattern;


# instance fields
.field public final g:Li0/m;

.field public final h:Li0/j;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "AVERAGE-BANDWIDTH=(\\d+)\\b"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Li0/p;->i:Ljava/util/regex/Pattern;

    .line 8
    .line 9
    const-string v0, "VIDEO=\"(.+?)\""

    .line 10
    .line 11
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    sput-object v0, Li0/p;->j:Ljava/util/regex/Pattern;

    .line 16
    .line 17
    const-string v0, "AUDIO=\"(.+?)\""

    .line 18
    .line 19
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    sput-object v0, Li0/p;->k:Ljava/util/regex/Pattern;

    .line 24
    .line 25
    const-string v0, "SUBTITLES=\"(.+?)\""

    .line 26
    .line 27
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    sput-object v0, Li0/p;->l:Ljava/util/regex/Pattern;

    .line 32
    .line 33
    const-string v0, "CLOSED-CAPTIONS=\"(.+?)\""

    .line 34
    .line 35
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    sput-object v0, Li0/p;->m:Ljava/util/regex/Pattern;

    .line 40
    .line 41
    const-string v0, "[^-]BANDWIDTH=(\\d+)\\b"

    .line 42
    .line 43
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    sput-object v0, Li0/p;->n:Ljava/util/regex/Pattern;

    .line 48
    .line 49
    const-string v0, "CHANNELS=\"(.+?)\""

    .line 50
    .line 51
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    sput-object v0, Li0/p;->o:Ljava/util/regex/Pattern;

    .line 56
    .line 57
    const-string v0, "CODECS=\"(.+?)\""

    .line 58
    .line 59
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    sput-object v0, Li0/p;->p:Ljava/util/regex/Pattern;

    .line 64
    .line 65
    const-string v0, "RESOLUTION=(\\d+x\\d+)"

    .line 66
    .line 67
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    sput-object v0, Li0/p;->q:Ljava/util/regex/Pattern;

    .line 72
    .line 73
    const-string v0, "FRAME-RATE=([\\d\\.]+)\\b"

    .line 74
    .line 75
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    sput-object v0, Li0/p;->r:Ljava/util/regex/Pattern;

    .line 80
    .line 81
    const-string v0, "#EXT-X-TARGETDURATION:(\\d+)\\b"

    .line 82
    .line 83
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    sput-object v0, Li0/p;->s:Ljava/util/regex/Pattern;

    .line 88
    .line 89
    const-string v0, "DURATION=([\\d\\.]+)\\b"

    .line 90
    .line 91
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    sput-object v0, Li0/p;->t:Ljava/util/regex/Pattern;

    .line 96
    .line 97
    const-string v0, "PART-TARGET=([\\d\\.]+)\\b"

    .line 98
    .line 99
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    sput-object v0, Li0/p;->u:Ljava/util/regex/Pattern;

    .line 104
    .line 105
    const-string v0, "#EXT-X-VERSION:(\\d+)\\b"

    .line 106
    .line 107
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    sput-object v0, Li0/p;->v:Ljava/util/regex/Pattern;

    .line 112
    .line 113
    const-string v0, "#EXT-X-PLAYLIST-TYPE:(.+)\\b"

    .line 114
    .line 115
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    sput-object v0, Li0/p;->w:Ljava/util/regex/Pattern;

    .line 120
    .line 121
    const-string v0, "CAN-SKIP-UNTIL=([\\d\\.]+)\\b"

    .line 122
    .line 123
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    sput-object v0, Li0/p;->x:Ljava/util/regex/Pattern;

    .line 128
    .line 129
    const-string v0, "CAN-SKIP-DATERANGES"

    .line 130
    .line 131
    invoke-static {v0}, Li0/p;->a(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    sput-object v0, Li0/p;->y:Ljava/util/regex/Pattern;

    .line 136
    .line 137
    const-string v0, "SKIPPED-SEGMENTS=(\\d+)\\b"

    .line 138
    .line 139
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    sput-object v0, Li0/p;->z:Ljava/util/regex/Pattern;

    .line 144
    .line 145
    const-string v0, "[:|,]HOLD-BACK=([\\d\\.]+)\\b"

    .line 146
    .line 147
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    sput-object v0, Li0/p;->A:Ljava/util/regex/Pattern;

    .line 152
    .line 153
    const-string v0, "PART-HOLD-BACK=([\\d\\.]+)\\b"

    .line 154
    .line 155
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    sput-object v0, Li0/p;->B:Ljava/util/regex/Pattern;

    .line 160
    .line 161
    const-string v0, "CAN-BLOCK-RELOAD"

    .line 162
    .line 163
    invoke-static {v0}, Li0/p;->a(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    sput-object v0, Li0/p;->C:Ljava/util/regex/Pattern;

    .line 168
    .line 169
    const-string v0, "#EXT-X-MEDIA-SEQUENCE:(\\d+)\\b"

    .line 170
    .line 171
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    sput-object v0, Li0/p;->D:Ljava/util/regex/Pattern;

    .line 176
    .line 177
    const-string v0, "#EXTINF:([\\d\\.]+)\\b"

    .line 178
    .line 179
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    sput-object v0, Li0/p;->E:Ljava/util/regex/Pattern;

    .line 184
    .line 185
    const-string v0, "#EXTINF:[\\d\\.]+\\b,(.+)"

    .line 186
    .line 187
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 188
    .line 189
    .line 190
    move-result-object v0

    .line 191
    sput-object v0, Li0/p;->F:Ljava/util/regex/Pattern;

    .line 192
    .line 193
    const-string v0, "LAST-MSN=(\\d+)\\b"

    .line 194
    .line 195
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 196
    .line 197
    .line 198
    move-result-object v0

    .line 199
    sput-object v0, Li0/p;->G:Ljava/util/regex/Pattern;

    .line 200
    .line 201
    const-string v0, "LAST-PART=(\\d+)\\b"

    .line 202
    .line 203
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 204
    .line 205
    .line 206
    move-result-object v0

    .line 207
    sput-object v0, Li0/p;->H:Ljava/util/regex/Pattern;

    .line 208
    .line 209
    const-string v0, "TIME-OFFSET=(-?[\\d\\.]+)\\b"

    .line 210
    .line 211
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    sput-object v0, Li0/p;->I:Ljava/util/regex/Pattern;

    .line 216
    .line 217
    const-string v0, "#EXT-X-BYTERANGE:(\\d+(?:@\\d+)?)\\b"

    .line 218
    .line 219
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    sput-object v0, Li0/p;->J:Ljava/util/regex/Pattern;

    .line 224
    .line 225
    const-string v0, "BYTERANGE=\"(\\d+(?:@\\d+)?)\\b\""

    .line 226
    .line 227
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 228
    .line 229
    .line 230
    move-result-object v0

    .line 231
    sput-object v0, Li0/p;->K:Ljava/util/regex/Pattern;

    .line 232
    .line 233
    const-string v0, "BYTERANGE-START=(\\d+)\\b"

    .line 234
    .line 235
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    sput-object v0, Li0/p;->L:Ljava/util/regex/Pattern;

    .line 240
    .line 241
    const-string v0, "BYTERANGE-LENGTH=(\\d+)\\b"

    .line 242
    .line 243
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 244
    .line 245
    .line 246
    move-result-object v0

    .line 247
    sput-object v0, Li0/p;->M:Ljava/util/regex/Pattern;

    .line 248
    .line 249
    const-string v0, "METHOD=(NONE|AES-128|SAMPLE-AES|SAMPLE-AES-CENC|SAMPLE-AES-CTR)\\s*(?:,|$)"

    .line 250
    .line 251
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    sput-object v0, Li0/p;->N:Ljava/util/regex/Pattern;

    .line 256
    .line 257
    const-string v0, "KEYFORMAT=\"(.+?)\""

    .line 258
    .line 259
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 260
    .line 261
    .line 262
    move-result-object v0

    .line 263
    sput-object v0, Li0/p;->O:Ljava/util/regex/Pattern;

    .line 264
    .line 265
    const-string v0, "KEYFORMATVERSIONS=\"(.+?)\""

    .line 266
    .line 267
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 268
    .line 269
    .line 270
    move-result-object v0

    .line 271
    sput-object v0, Li0/p;->P:Ljava/util/regex/Pattern;

    .line 272
    .line 273
    const-string v0, "URI=\"(.+?)\""

    .line 274
    .line 275
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 276
    .line 277
    .line 278
    move-result-object v0

    .line 279
    sput-object v0, Li0/p;->Q:Ljava/util/regex/Pattern;

    .line 280
    .line 281
    const-string v0, "IV=([^,.*]+)"

    .line 282
    .line 283
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 284
    .line 285
    .line 286
    move-result-object v0

    .line 287
    sput-object v0, Li0/p;->R:Ljava/util/regex/Pattern;

    .line 288
    .line 289
    const-string v0, "TYPE=(AUDIO|VIDEO|SUBTITLES|CLOSED-CAPTIONS)"

    .line 290
    .line 291
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 292
    .line 293
    .line 294
    move-result-object v0

    .line 295
    sput-object v0, Li0/p;->S:Ljava/util/regex/Pattern;

    .line 296
    .line 297
    const-string v0, "TYPE=(PART|MAP)"

    .line 298
    .line 299
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 300
    .line 301
    .line 302
    move-result-object v0

    .line 303
    sput-object v0, Li0/p;->T:Ljava/util/regex/Pattern;

    .line 304
    .line 305
    const-string v0, "LANGUAGE=\"(.+?)\""

    .line 306
    .line 307
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 308
    .line 309
    .line 310
    move-result-object v0

    .line 311
    sput-object v0, Li0/p;->U:Ljava/util/regex/Pattern;

    .line 312
    .line 313
    const-string v0, "NAME=\"(.+?)\""

    .line 314
    .line 315
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 316
    .line 317
    .line 318
    move-result-object v0

    .line 319
    sput-object v0, Li0/p;->V:Ljava/util/regex/Pattern;

    .line 320
    .line 321
    const-string v0, "GROUP-ID=\"(.+?)\""

    .line 322
    .line 323
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 324
    .line 325
    .line 326
    move-result-object v0

    .line 327
    sput-object v0, Li0/p;->W:Ljava/util/regex/Pattern;

    .line 328
    .line 329
    const-string v0, "CHARACTERISTICS=\"(.+?)\""

    .line 330
    .line 331
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 332
    .line 333
    .line 334
    move-result-object v0

    .line 335
    sput-object v0, Li0/p;->X:Ljava/util/regex/Pattern;

    .line 336
    .line 337
    const-string v0, "INSTREAM-ID=\"((?:CC|SERVICE)\\d+)\""

    .line 338
    .line 339
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 340
    .line 341
    .line 342
    move-result-object v0

    .line 343
    sput-object v0, Li0/p;->Y:Ljava/util/regex/Pattern;

    .line 344
    .line 345
    const-string v0, "AUTOSELECT"

    .line 346
    .line 347
    invoke-static {v0}, Li0/p;->a(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 348
    .line 349
    .line 350
    move-result-object v0

    .line 351
    sput-object v0, Li0/p;->Z:Ljava/util/regex/Pattern;

    .line 352
    .line 353
    const-string v0, "DEFAULT"

    .line 354
    .line 355
    invoke-static {v0}, Li0/p;->a(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 356
    .line 357
    .line 358
    move-result-object v0

    .line 359
    sput-object v0, Li0/p;->a0:Ljava/util/regex/Pattern;

    .line 360
    .line 361
    const-string v0, "FORCED"

    .line 362
    .line 363
    invoke-static {v0}, Li0/p;->a(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 364
    .line 365
    .line 366
    move-result-object v0

    .line 367
    sput-object v0, Li0/p;->b0:Ljava/util/regex/Pattern;

    .line 368
    .line 369
    const-string v0, "INDEPENDENT"

    .line 370
    .line 371
    invoke-static {v0}, Li0/p;->a(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 372
    .line 373
    .line 374
    move-result-object v0

    .line 375
    sput-object v0, Li0/p;->c0:Ljava/util/regex/Pattern;

    .line 376
    .line 377
    const-string v0, "GAP"

    .line 378
    .line 379
    invoke-static {v0}, Li0/p;->a(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 380
    .line 381
    .line 382
    move-result-object v0

    .line 383
    sput-object v0, Li0/p;->d0:Ljava/util/regex/Pattern;

    .line 384
    .line 385
    const-string v0, "PRECISE"

    .line 386
    .line 387
    invoke-static {v0}, Li0/p;->a(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 388
    .line 389
    .line 390
    move-result-object v0

    .line 391
    sput-object v0, Li0/p;->e0:Ljava/util/regex/Pattern;

    .line 392
    .line 393
    const-string v0, "VALUE=\"(.+?)\""

    .line 394
    .line 395
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 396
    .line 397
    .line 398
    move-result-object v0

    .line 399
    sput-object v0, Li0/p;->f0:Ljava/util/regex/Pattern;

    .line 400
    .line 401
    const-string v0, "IMPORT=\"(.+?)\""

    .line 402
    .line 403
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 404
    .line 405
    .line 406
    move-result-object v0

    .line 407
    sput-object v0, Li0/p;->g0:Ljava/util/regex/Pattern;

    .line 408
    .line 409
    const-string v0, "\\{\\$([a-zA-Z0-9\\-_]+)\\}"

    .line 410
    .line 411
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 412
    .line 413
    .line 414
    move-result-object v0

    .line 415
    sput-object v0, Li0/p;->h0:Ljava/util/regex/Pattern;

    .line 416
    .line 417
    return-void
.end method

.method public constructor <init>(Li0/m;Li0/j;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Li0/p;->g:Li0/m;

    .line 5
    .line 6
    iput-object p2, p0, Li0/p;->h:Li0/j;

    .line 7
    .line 8
    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/util/regex/Pattern;
    .locals 1

    .line 1
    const-string v0, "=(NO|YES)"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public static b(Ljava/lang/String;[LV/i;)LV/j;
    .locals 7

    .line 1
    array-length v0, p1

    .line 2
    new-array v0, v0, [LV/i;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    :goto_0
    array-length v2, p1

    .line 6
    if-ge v1, v2, :cond_0

    .line 7
    .line 8
    aget-object v2, p1, v1

    .line 9
    .line 10
    new-instance v3, LV/i;

    .line 11
    .line 12
    iget-object v4, v2, LV/i;->i:Ljava/lang/String;

    .line 13
    .line 14
    iget-object v5, v2, LV/i;->j:Ljava/lang/String;

    .line 15
    .line 16
    iget-object v2, v2, LV/i;->h:Ljava/util/UUID;

    .line 17
    .line 18
    const/4 v6, 0x0

    .line 19
    invoke-direct {v3, v2, v4, v5, v6}, LV/i;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 20
    .line 21
    .line 22
    aput-object v3, v0, v1

    .line 23
    .line 24
    add-int/lit8 v1, v1, 0x1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    new-instance p1, LV/j;

    .line 28
    .line 29
    const/4 v1, 0x1

    .line 30
    invoke-direct {p1, p0, v1, v0}, LV/j;-><init>(Ljava/lang/String;Z[LV/i;)V

    .line 31
    .line 32
    .line 33
    return-object p1
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)LV/i;
    .locals 8

    .line 1
    sget-object v0, Li0/p;->P:Ljava/util/regex/Pattern;

    .line 2
    .line 3
    const-string v1, "1"

    .line 4
    .line 5
    invoke-static {p0, v0, v1, p2}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v2, "urn:uuid:edef8ba9-79d6-4ace-a3c8-27dcd51d21ed"

    .line 10
    .line 11
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    const/4 v3, 0x0

    .line 16
    const/16 v4, 0x2c

    .line 17
    .line 18
    const-string v5, "video/mp4"

    .line 19
    .line 20
    sget-object v6, Li0/p;->Q:Ljava/util/regex/Pattern;

    .line 21
    .line 22
    const/4 v7, 0x0

    .line 23
    if-eqz v2, :cond_0

    .line 24
    .line 25
    invoke-static {p0, v6, p2}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    new-instance p1, LV/i;

    .line 30
    .line 31
    sget-object p2, LV/e;->d:Ljava/util/UUID;

    .line 32
    .line 33
    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(I)I

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-static {p0, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    invoke-direct {p1, p2, v7, v5, p0}, LV/i;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 46
    .line 47
    .line 48
    return-object p1

    .line 49
    :cond_0
    const-string v2, "com.widevine"

    .line 50
    .line 51
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v2

    .line 55
    if-eqz v2, :cond_1

    .line 56
    .line 57
    new-instance p1, LV/i;

    .line 58
    .line 59
    sget-object p2, LV/e;->d:Ljava/util/UUID;

    .line 60
    .line 61
    sget v0, LY/x;->a:I

    .line 62
    .line 63
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 64
    .line 65
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    const-string v0, "hls"

    .line 70
    .line 71
    invoke-direct {p1, p2, v7, v0, p0}, LV/i;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 72
    .line 73
    .line 74
    return-object p1

    .line 75
    :cond_1
    const-string v2, "com.microsoft.playready"

    .line 76
    .line 77
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result p1

    .line 81
    if-eqz p1, :cond_4

    .line 82
    .line 83
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    move-result p1

    .line 87
    if-eqz p1, :cond_4

    .line 88
    .line 89
    invoke-static {p0, v6, p2}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(I)I

    .line 94
    .line 95
    .line 96
    move-result p1

    .line 97
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    invoke-static {p0, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    sget-object p1, LV/e;->e:Ljava/util/UUID;

    .line 106
    .line 107
    if-eqz p0, :cond_2

    .line 108
    .line 109
    array-length p2, p0

    .line 110
    goto :goto_0

    .line 111
    :cond_2
    const/4 p2, 0x0

    .line 112
    :goto_0
    add-int/lit8 p2, p2, 0x20

    .line 113
    .line 114
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 119
    .line 120
    .line 121
    const p2, 0x70737368    # 3.013775E29f

    .line 122
    .line 123
    .line 124
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 125
    .line 126
    .line 127
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 128
    .line 129
    .line 130
    invoke-virtual {p1}, Ljava/util/UUID;->getMostSignificantBits()J

    .line 131
    .line 132
    .line 133
    move-result-wide v1

    .line 134
    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 135
    .line 136
    .line 137
    invoke-virtual {p1}, Ljava/util/UUID;->getLeastSignificantBits()J

    .line 138
    .line 139
    .line 140
    move-result-wide v1

    .line 141
    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 142
    .line 143
    .line 144
    if-eqz p0, :cond_3

    .line 145
    .line 146
    array-length p2, p0

    .line 147
    if-eqz p2, :cond_3

    .line 148
    .line 149
    array-length p2, p0

    .line 150
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 151
    .line 152
    .line 153
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 154
    .line 155
    .line 156
    goto :goto_1

    .line 157
    :cond_3
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 158
    .line 159
    .line 160
    :goto_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    .line 161
    .line 162
    .line 163
    move-result-object p0

    .line 164
    new-instance p2, LV/i;

    .line 165
    .line 166
    invoke-direct {p2, p1, v7, v5, p0}, LV/i;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 167
    .line 168
    .line 169
    return-object p2

    .line 170
    :cond_4
    return-object v7
.end method

.method public static d(Li0/m;Li0/j;LE/o;Ljava/lang/String;)Li0/j;
    .locals 95

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1
    iget-boolean v3, v0, Li0/n;->c:Z

    .line 2
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 3
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 4
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 5
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 6
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 7
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 8
    new-instance v8, Li0/i;

    const/16 v19, 0x0

    const-wide v20, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v22, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v24, 0x0

    move-object/from16 v16, v8

    invoke-direct/range {v16 .. v24}, Li0/i;-><init>(JZJJZ)V

    .line 9
    new-instance v10, Ljava/util/TreeMap;

    invoke-direct {v10}, Ljava/util/TreeMap;-><init>()V

    const-wide/16 v16, 0x0

    .line 10
    const-string v13, ""

    const-wide/16 v20, -0x1

    move/from16 v36, v3

    move-object/from16 v57, v8

    move-object/from16 v42, v13

    move-wide/from16 v25, v16

    move-wide/from16 v29, v25

    move-wide/from16 v39, v29

    move-wide/from16 v51, v39

    move-wide/from16 v53, v51

    move-wide/from16 v82, v53

    move-wide/from16 v86, v82

    move-wide/from16 v88, v86

    move-wide/from16 v77, v20

    const/4 v3, 0x0

    const-wide v22, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v24, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v31, 0x1

    const-wide v32, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v34, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v41, 0x0

    const/16 v55, 0x0

    const/16 v76, 0x0

    const/16 v79, 0x0

    const/16 v80, 0x0

    const/16 v81, 0x0

    const/16 v84, 0x0

    const/16 v85, 0x0

    move-object v8, v6

    const/4 v6, 0x0

    .line 11
    :cond_0
    :goto_0
    invoke-virtual/range {p2 .. p2}, LE/o;->B()Z

    move-result v43

    if-eqz v43, :cond_55

    .line 12
    invoke-virtual/range {p2 .. p2}, LE/o;->E()Ljava/lang/String;

    move-result-object v14

    .line 13
    const-string v11, "#EXT"

    invoke-virtual {v14, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 14
    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 15
    :cond_1
    const-string v11, "#EXT-X-PLAYLIST-TYPE"

    invoke-virtual {v14, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 16
    sget-object v11, Li0/p;->w:Ljava/util/regex/Pattern;

    invoke-static {v14, v11, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v11

    .line 17
    const-string v14, "VOD"

    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    .line 18
    :cond_2
    const-string v14, "EVENT"

    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    const/4 v3, 0x2

    goto :goto_0

    .line 19
    :cond_3
    const-string v11, "#EXT-X-I-FRAMES-ONLY"

    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    const/16 v84, 0x1

    goto :goto_0

    .line 20
    :cond_4
    const-string v11, "#EXT-X-START"

    invoke-virtual {v14, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    const-wide v43, 0x412e848000000000L    # 1000000.0

    if-eqz v11, :cond_5

    .line 21
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    sget-object v11, Li0/p;->I:Ljava/util/regex/Pattern;

    invoke-static {v14, v11, v2}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v22

    move-object/from16 v91, v13

    mul-double v12, v22, v43

    double-to-long v12, v12

    .line 22
    sget-object v2, Li0/p;->e0:Ljava/util/regex/Pattern;

    .line 23
    invoke-static {v14, v2}, Li0/p;->f(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v24

    move-wide/from16 v22, v12

    :goto_1
    move-object/from16 v13, v91

    goto :goto_0

    :cond_5
    move-object/from16 v91, v13

    .line 24
    const-string v12, "#EXT-X-SERVER-CONTROL"

    invoke-virtual {v14, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_9

    .line 25
    sget-object v2, Li0/p;->x:Ljava/util/regex/Pattern;

    invoke-static {v14, v2}, Li0/p;->g(Ljava/lang/String;Ljava/util/regex/Pattern;)D

    move-result-wide v12

    const-wide/high16 v45, -0x3c20000000000000L    # -9.223372036854776E18

    cmpl-double v2, v12, v45

    if-nez v2, :cond_6

    const-wide v57, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_2

    :cond_6
    mul-double v12, v12, v43

    double-to-long v12, v12

    move-wide/from16 v57, v12

    .line 26
    :goto_2
    sget-object v2, Li0/p;->y:Ljava/util/regex/Pattern;

    .line 27
    invoke-static {v14, v2}, Li0/p;->f(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v59

    .line 28
    sget-object v2, Li0/p;->A:Ljava/util/regex/Pattern;

    .line 29
    invoke-static {v14, v2}, Li0/p;->g(Ljava/lang/String;Ljava/util/regex/Pattern;)D

    move-result-wide v12

    cmpl-double v2, v12, v45

    if-nez v2, :cond_7

    const-wide v60, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_3

    :cond_7
    mul-double v12, v12, v43

    double-to-long v12, v12

    move-wide/from16 v60, v12

    .line 30
    :goto_3
    sget-object v2, Li0/p;->B:Ljava/util/regex/Pattern;

    invoke-static {v14, v2}, Li0/p;->g(Ljava/lang/String;Ljava/util/regex/Pattern;)D

    move-result-wide v12

    cmpl-double v2, v12, v45

    if-nez v2, :cond_8

    const-wide v62, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_4

    :cond_8
    mul-double v12, v12, v43

    double-to-long v12, v12

    move-wide/from16 v62, v12

    .line 31
    :goto_4
    sget-object v2, Li0/p;->C:Ljava/util/regex/Pattern;

    .line 32
    invoke-static {v14, v2}, Li0/p;->f(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v64

    .line 33
    new-instance v2, Li0/i;

    move-object/from16 v56, v2

    invoke-direct/range {v56 .. v64}, Li0/i;-><init>(JZJJZ)V

    move-object/from16 v57, v2

    goto :goto_1

    .line 34
    :cond_9
    const-string v12, "#EXT-X-PART-INF"

    invoke-virtual {v14, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 35
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    sget-object v12, Li0/p;->u:Ljava/util/regex/Pattern;

    invoke-static {v14, v12, v2}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12

    mul-double v12, v12, v43

    double-to-long v12, v12

    move-wide/from16 v34, v12

    goto :goto_1

    .line 36
    :cond_a
    const-string v12, "#EXT-X-MAP"

    invoke-virtual {v14, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    sget-object v13, Li0/p;->K:Ljava/util/regex/Pattern;

    const-string v11, "@"

    sget-object v2, Li0/p;->Q:Ljava/util/regex/Pattern;

    if-eqz v12, :cond_10

    .line 37
    invoke-static {v14, v2, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v44

    const/4 v2, 0x0

    .line 38
    invoke-static {v14, v13, v2, v4}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_b

    .line 39
    sget v2, LY/x;->a:I

    const/4 v2, -0x1

    .line 40
    invoke-virtual {v12, v11, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v11

    const/4 v2, 0x0

    .line 41
    aget-object v12, v11, v2

    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v77

    .line 42
    array-length v2, v11

    const/4 v12, 0x1

    if-le v2, v12, :cond_b

    .line 43
    aget-object v2, v11, v12

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v39

    :cond_b
    cmp-long v2, v77, v20

    if-nez v2, :cond_c

    move-wide/from16 v39, v16

    :cond_c
    if-eqz v76, :cond_e

    if-eqz v79, :cond_d

    goto :goto_5

    .line 44
    :cond_d
    const-string v0, "The encryption IV attribute must be present when an initialization segment is encrypted with METHOD=AES-128."

    invoke-static {v0}, LV/G;->b(Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    .line 45
    :cond_e
    :goto_5
    new-instance v85, Li0/g;

    move-object/from16 v43, v85

    move-wide/from16 v45, v39

    move-wide/from16 v47, v77

    move-object/from16 v49, v76

    move-object/from16 v50, v79

    invoke-direct/range {v43 .. v50}, Li0/g;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_f

    add-long v39, v39, v77

    :cond_f
    move-wide/from16 v77, v20

    goto/16 :goto_1

    .line 46
    :cond_10
    const-string v12, "#EXT-X-TARGETDURATION"

    invoke-virtual {v14, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    move-object/from16 v93, v8

    move-object/from16 v92, v9

    const-wide/32 v8, 0xf4240

    if-eqz v12, :cond_11

    .line 47
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    sget-object v11, Li0/p;->s:Ljava/util/regex/Pattern;

    invoke-static {v14, v11, v2}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v11, v2

    mul-long v32, v11, v8

    :goto_6
    move-object/from16 v13, v91

    :goto_7
    move-object/from16 v9, v92

    move-object/from16 v8, v93

    goto/16 :goto_0

    .line 48
    :cond_11
    const-string v12, "#EXT-X-MEDIA-SEQUENCE"

    invoke-virtual {v14, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_12

    .line 49
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    sget-object v8, Li0/p;->D:Ljava/util/regex/Pattern;

    invoke-static {v14, v8, v2}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v51

    move-wide/from16 v29, v51

    goto :goto_6

    .line 50
    :cond_12
    const-string v12, "#EXT-X-VERSION"

    invoke-virtual {v14, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_13

    .line 51
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    sget-object v8, Li0/p;->v:Ljava/util/regex/Pattern;

    invoke-static {v14, v8, v2}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v31

    goto :goto_6

    .line 52
    :cond_13
    const-string v12, "#EXT-X-DEFINE"

    invoke-virtual {v14, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_16

    .line 53
    sget-object v2, Li0/p;->g0:Ljava/util/regex/Pattern;

    const/4 v8, 0x0

    invoke-static {v14, v2, v8, v4}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_14

    .line 54
    iget-object v8, v0, Li0/m;->j:Ljava/util/Map;

    invoke-interface {v8, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_15

    .line 55
    invoke-virtual {v4, v2, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 56
    :cond_14
    sget-object v2, Li0/p;->V:Ljava/util/regex/Pattern;

    .line 57
    invoke-static {v14, v2, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    sget-object v8, Li0/p;->f0:Ljava/util/regex/Pattern;

    .line 58
    invoke-static {v14, v8, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v8

    .line 59
    invoke-virtual {v4, v2, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    :goto_8
    move-object/from16 v9, p3

    move-object v8, v5

    move-object/from16 v94, v6

    move-object/from16 v12, v80

    :goto_9
    move-object/from16 v11, v93

    goto/16 :goto_21

    .line 60
    :cond_16
    const-string v12, "#EXTINF"

    invoke-virtual {v14, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_17

    .line 61
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    sget-object v11, Li0/p;->E:Ljava/util/regex/Pattern;

    invoke-static {v14, v11, v2}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    .line 62
    new-instance v11, Ljava/math/BigDecimal;

    invoke-direct {v11, v2}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    .line 63
    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, v8, v9}, Ljava/math/BigDecimal;-><init>(J)V

    invoke-virtual {v11, v2}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigDecimal;->longValue()J

    move-result-wide v86

    .line 64
    sget-object v2, Li0/p;->F:Ljava/util/regex/Pattern;

    move-object/from16 v8, v91

    invoke-static {v14, v2, v8, v4}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v42

    move-object v13, v8

    goto/16 :goto_7

    :cond_17
    move-object/from16 v8, v91

    .line 65
    const-string v9, "#EXT-X-SKIP"

    invoke-virtual {v14, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    const-wide/16 v47, 0x1

    if-eqz v9, :cond_20

    .line 66
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    sget-object v9, Li0/p;->z:Ljava/util/regex/Pattern;

    invoke-static {v14, v9, v2}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-eqz v1, :cond_18

    .line 67
    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_18

    const/4 v9, 0x1

    goto :goto_a

    :cond_18
    const/4 v9, 0x0

    :goto_a
    invoke-static {v9}, LY/l;->i(Z)V

    .line 68
    sget v9, LY/x;->a:I

    iget-wide v11, v1, Li0/j;->k:J

    sub-long v11, v29, v11

    long-to-int v9, v11

    add-int/2addr v2, v9

    if-ltz v9, :cond_1f

    .line 69
    iget-object v11, v1, Li0/j;->r:LG1/G;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-gt v2, v12, :cond_1f

    :goto_b
    if-ge v9, v2, :cond_1e

    .line 70
    invoke-interface {v11, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Li0/g;

    .line 71
    iget-wide v13, v1, Li0/j;->k:J

    cmp-long v41, v29, v13

    if-eqz v41, :cond_1a

    .line 72
    iget v13, v1, Li0/j;->j:I

    sub-int v13, v13, v28

    iget v14, v12, Li0/h;->j:I

    add-int/2addr v13, v14

    .line 73
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    move-wide/from16 v43, v82

    const/4 v0, 0x0

    .line 74
    :goto_c
    iget-object v1, v12, Li0/g;->s:LG1/G;

    move/from16 v45, v2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_19

    .line 75
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li0/e;

    .line 76
    new-instance v2, Li0/e;

    move-object/from16 v58, v2

    move-object/from16 v91, v8

    .line 77
    iget-boolean v8, v1, Li0/e;->r:Z

    move/from16 v74, v8

    move-object v8, v5

    move-object/from16 v94, v6

    .line 78
    iget-wide v5, v1, Li0/h;->p:J

    move-wide/from16 v71, v5

    iget-boolean v5, v1, Li0/h;->q:Z

    move/from16 v73, v5

    iget-object v5, v1, Li0/h;->g:Ljava/lang/String;

    move-object/from16 v59, v5

    iget-object v5, v1, Li0/h;->h:Li0/g;

    move-object/from16 v60, v5

    iget-wide v5, v1, Li0/h;->i:J

    move-wide/from16 v61, v5

    iget-object v5, v1, Li0/h;->l:LV/j;

    move-object/from16 v66, v5

    iget-object v5, v1, Li0/h;->m:Ljava/lang/String;

    move-object/from16 v67, v5

    iget-object v5, v1, Li0/h;->n:Ljava/lang/String;

    move-object/from16 v68, v5

    iget-wide v5, v1, Li0/h;->o:J

    move-wide/from16 v69, v5

    iget-boolean v5, v1, Li0/e;->s:Z

    move/from16 v75, v5

    move/from16 v63, v13

    move-wide/from16 v64, v43

    invoke-direct/range {v58 .. v75}, Li0/e;-><init>(Ljava/lang/String;Li0/g;JIJLV/j;Ljava/lang/String;Ljava/lang/String;JJZZZ)V

    .line 79
    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 80
    iget-wide v1, v1, Li0/h;->i:J

    add-long v43, v43, v1

    const/4 v1, 0x1

    add-int/2addr v0, v1

    move-object v5, v8

    move/from16 v2, v45

    move-object/from16 v8, v91

    move-object/from16 v6, v94

    goto :goto_c

    :cond_19
    move-object/from16 v94, v6

    move-object/from16 v91, v8

    move-object v8, v5

    .line 81
    new-instance v0, Li0/g;

    move-object/from16 v58, v0

    iget-wide v1, v12, Li0/h;->p:J

    move-wide/from16 v72, v1

    iget-boolean v1, v12, Li0/h;->q:Z

    move/from16 v74, v1

    iget-object v1, v12, Li0/h;->g:Ljava/lang/String;

    move-object/from16 v59, v1

    iget-object v1, v12, Li0/h;->h:Li0/g;

    move-object/from16 v60, v1

    iget-object v1, v12, Li0/g;->r:Ljava/lang/String;

    move-object/from16 v61, v1

    iget-wide v1, v12, Li0/h;->i:J

    move-wide/from16 v62, v1

    iget-object v1, v12, Li0/h;->l:LV/j;

    move-object/from16 v67, v1

    iget-object v1, v12, Li0/h;->m:Ljava/lang/String;

    move-object/from16 v68, v1

    iget-object v1, v12, Li0/h;->n:Ljava/lang/String;

    move-object/from16 v69, v1

    iget-wide v1, v12, Li0/h;->o:J

    move-wide/from16 v70, v1

    move/from16 v64, v13

    move-wide/from16 v65, v82

    move-object/from16 v75, v14

    invoke-direct/range {v58 .. v75}, Li0/g;-><init>(Ljava/lang/String;Li0/g;Ljava/lang/String;JIJLV/j;Ljava/lang/String;Ljava/lang/String;JJZLjava/util/List;)V

    move-object v12, v0

    goto :goto_d

    :cond_1a
    move/from16 v45, v2

    move-object/from16 v94, v6

    move-object/from16 v91, v8

    move-object v8, v5

    .line 82
    :goto_d
    invoke-virtual {v15, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    iget-wide v0, v12, Li0/h;->i:J

    add-long v82, v82, v0

    .line 84
    iget-wide v0, v12, Li0/h;->p:J

    cmp-long v2, v0, v20

    if-eqz v2, :cond_1b

    .line 85
    iget-wide v5, v12, Li0/h;->o:J

    add-long v39, v5, v0

    .line 86
    :cond_1b
    iget-object v0, v12, Li0/h;->n:Ljava/lang/String;

    if-eqz v0, :cond_1c

    .line 87
    invoke-static/range {v51 .. v52}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    :cond_1c
    move-object/from16 v79, v0

    :cond_1d
    add-long v51, v51, v47

    const/4 v0, 0x1

    add-int/2addr v9, v0

    .line 88
    iget v0, v12, Li0/h;->j:I

    iget-object v1, v12, Li0/h;->h:Li0/g;

    iget-object v2, v12, Li0/h;->l:LV/j;

    iget-object v5, v12, Li0/h;->m:Ljava/lang/String;

    move/from16 v81, v0

    move-object/from16 v85, v1

    move-object/from16 v41, v2

    move-object/from16 v76, v5

    move-object v5, v8

    move/from16 v2, v45

    move-wide/from16 v53, v82

    move-object/from16 v8, v91

    move-object/from16 v6, v94

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_b

    :cond_1e
    move-object/from16 v94, v6

    move-object/from16 v91, v8

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_6

    .line 89
    :cond_1f
    new-instance v0, Li0/o;

    .line 90
    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    .line 91
    throw v0

    :cond_20
    move-object/from16 v94, v6

    move-object/from16 v91, v8

    move-object v8, v5

    .line 92
    const-string v0, "#EXT-X-KEY"

    invoke-virtual {v14, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 93
    sget-object v0, Li0/p;->N:Ljava/util/regex/Pattern;

    invoke-static {v14, v0, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 94
    sget-object v1, Li0/p;->O:Ljava/util/regex/Pattern;

    const-string v5, "identity"

    invoke-static {v14, v1, v5, v4}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    .line 95
    const-string v6, "NONE"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_21

    .line 96
    invoke-virtual {v10}, Ljava/util/TreeMap;->clear()V

    const/16 v41, 0x0

    const/16 v76, 0x0

    const/16 v79, 0x0

    goto :goto_12

    .line 97
    :cond_21
    sget-object v6, Li0/p;->R:Ljava/util/regex/Pattern;

    const/4 v9, 0x0

    invoke-static {v14, v6, v9, v4}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v6

    .line 98
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    .line 99
    const-string v1, "AES-128"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 100
    invoke-static {v14, v2, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v76, v0

    move-object/from16 v79, v6

    goto :goto_12

    :cond_22
    move-object/from16 v79, v6

    :goto_e
    const/16 v76, 0x0

    goto :goto_12

    :cond_23
    move-object/from16 v12, v80

    if-nez v12, :cond_26

    .line 101
    const-string v2, "SAMPLE-AES-CENC"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    const-string v2, "SAMPLE-AES-CTR"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_10

    .line 102
    :cond_24
    const-string v0, "cbcs"

    :goto_f
    move-object/from16 v80, v0

    goto :goto_11

    .line 103
    :cond_25
    :goto_10
    const-string v0, "cenc"

    goto :goto_f

    :cond_26
    move-object/from16 v80, v12

    .line 104
    :goto_11
    invoke-static {v14, v1, v4}, Li0/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)LV/i;

    move-result-object v0

    if-eqz v0, :cond_22

    .line 105
    invoke-virtual {v10, v1, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v79, v6

    const/16 v41, 0x0

    goto :goto_e

    :goto_12
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v5, v8

    :goto_13
    move-object/from16 v13, v91

    move-object/from16 v9, v92

    move-object/from16 v8, v93

    :goto_14
    move-object/from16 v6, v94

    goto/16 :goto_0

    :cond_27
    move-object/from16 v12, v80

    .line 106
    const-string v0, "#EXT-X-BYTERANGE"

    invoke-virtual {v14, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 107
    sget-object v0, Li0/p;->J:Ljava/util/regex/Pattern;

    invoke-static {v14, v0, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 108
    sget v1, LY/x;->a:I

    const/4 v1, -0x1

    .line 109
    invoke-virtual {v0, v11, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 110
    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v77

    .line 111
    array-length v1, v0

    const/4 v5, 0x1

    if-le v1, v5, :cond_28

    .line 112
    aget-object v0, v0, v5

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    move-wide/from16 v39, v0

    :cond_28
    :goto_15
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v5, v8

    move-object/from16 v80, v12

    goto :goto_13

    :cond_29
    const/4 v5, 0x1

    .line 113
    const-string v0, "#EXT-X-DISCONTINUITY-SEQUENCE"

    invoke-virtual {v14, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x3a

    if-eqz v0, :cond_2a

    .line 114
    invoke-virtual {v14, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/2addr v0, v5

    invoke-virtual {v14, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v5, v8

    move-object/from16 v80, v12

    move-object/from16 v13, v91

    move-object/from16 v9, v92

    move-object/from16 v8, v93

    move-object/from16 v6, v94

    const/16 v27, 0x1

    goto/16 :goto_0

    .line 115
    :cond_2a
    const-string v0, "#EXT-X-DISCONTINUITY"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    add-int/lit8 v81, v81, 0x1

    goto :goto_15

    .line 116
    :cond_2b
    const-string v0, "#EXT-X-PROGRAM-DATE-TIME"

    invoke-virtual {v14, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_33

    cmp-long v0, v25, v16

    if-nez v0, :cond_32

    .line 117
    invoke-virtual {v14, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/2addr v0, v5

    invoke-virtual {v14, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 118
    sget-object v1, LY/x;->g:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 119
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_31

    const/16 v0, 0x9

    .line 120
    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2c

    :goto_16
    const/4 v0, 0x0

    goto :goto_17

    .line 121
    :cond_2c
    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Z"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    goto :goto_16

    :cond_2d
    const/16 v0, 0xc

    .line 122
    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x3c

    const/16 v2, 0xd

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v0, v2

    const/16 v2, 0xb

    .line 123
    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const-string v5, "-"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    const/4 v2, -0x1

    mul-int/lit8 v0, v0, -0x1

    .line 124
    :cond_2e
    :goto_17
    new-instance v2, Ljava/util/GregorianCalendar;

    const-string v5, "GMT"

    invoke-static {v5}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;)V

    .line 125
    invoke-virtual {v2}, Ljava/util/Calendar;->clear()V

    const/4 v5, 0x1

    .line 126
    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v59

    const/4 v6, 0x2

    .line 127
    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 v60, v6, -0x1

    const/4 v5, 0x3

    .line 128
    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v61

    const/4 v6, 0x4

    .line 129
    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v62

    const/4 v6, 0x5

    .line 130
    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v63

    const/4 v6, 0x6

    .line 131
    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v64

    move-object/from16 v58, v2

    .line 132
    invoke-virtual/range {v58 .. v64}, Ljava/util/Calendar;->set(IIIIII)V

    const/16 v6, 0x8

    .line 133
    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_2f

    .line 134
    new-instance v11, Ljava/math/BigDecimal;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "0."

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v11, v1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    .line 135
    invoke-virtual {v11, v5}, Ljava/math/BigDecimal;->movePointRight(I)Ljava/math/BigDecimal;

    move-result-object v1

    invoke-virtual {v1}, Ljava/math/BigDecimal;->intValue()I

    move-result v1

    const/16 v5, 0xe

    invoke-virtual {v2, v5, v1}, Ljava/util/Calendar;->set(II)V

    .line 136
    :cond_2f
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    if-eqz v0, :cond_30

    int-to-long v5, v0

    const-wide/32 v13, 0xea60

    mul-long v5, v5, v13

    sub-long/2addr v1, v5

    .line 137
    :cond_30
    invoke-static {v1, v2}, LY/x;->L(J)J

    move-result-wide v0

    sub-long v25, v0, v82

    goto/16 :goto_15

    .line 138
    :cond_31
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid date/time format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    :cond_32
    move-object/from16 v9, p3

    goto/16 :goto_9

    .line 139
    :cond_33
    const-string v1, "#EXT-X-GAP"

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v5, v8

    move-object/from16 v80, v12

    move-object/from16 v13, v91

    move-object/from16 v9, v92

    move-object/from16 v8, v93

    move-object/from16 v6, v94

    const/16 v55, 0x1

    goto/16 :goto_0

    .line 140
    :cond_34
    const-string v1, "#EXT-X-INDEPENDENT-SEGMENTS"

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v5, v8

    move-object/from16 v80, v12

    move-object/from16 v13, v91

    move-object/from16 v9, v92

    move-object/from16 v8, v93

    move-object/from16 v6, v94

    const/16 v36, 0x1

    goto/16 :goto_0

    .line 141
    :cond_35
    const-string v1, "#EXT-X-ENDLIST"

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v5, v8

    move-object/from16 v80, v12

    move-object/from16 v13, v91

    move-object/from16 v9, v92

    move-object/from16 v8, v93

    move-object/from16 v6, v94

    const/16 v37, 0x1

    goto/16 :goto_0

    .line 142
    :cond_36
    const-string v1, "#EXT-X-RENDITION-REPORT"

    invoke-virtual {v14, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    .line 143
    sget-object v1, Li0/p;->G:Ljava/util/regex/Pattern;

    invoke-static {v14, v1}, Li0/p;->h(Ljava/lang/String;Ljava/util/regex/Pattern;)J

    move-result-wide v5

    .line 144
    sget-object v1, Li0/p;->H:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v14}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 145
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_37

    const/4 v9, 0x1

    .line 146
    invoke-virtual {v1, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    .line 147
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 148
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_18

    :cond_37
    const/4 v1, -0x1

    .line 149
    :goto_18
    invoke-static {v14, v2, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v9, p3

    .line 150
    invoke-static {v9, v2}, LY/l;->w(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 151
    new-instance v11, Li0/f;

    invoke-direct {v11, v2, v5, v6, v1}, Li0/f;-><init>(Landroid/net/Uri;JI)V

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_9

    :cond_38
    move-object/from16 v9, p3

    .line 152
    const-string v1, "#EXT-X-PRELOAD-HINT"

    invoke-virtual {v14, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_42

    if-eqz v94, :cond_39

    :goto_19
    goto/16 :goto_9

    .line 153
    :cond_39
    sget-object v1, Li0/p;->T:Ljava/util/regex/Pattern;

    invoke-static {v14, v1, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    .line 154
    const-string v5, "PART"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3a

    goto :goto_19

    .line 155
    :cond_3a
    invoke-static {v14, v2, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v59

    .line 156
    sget-object v1, Li0/p;->L:Ljava/util/regex/Pattern;

    .line 157
    invoke-static {v14, v1}, Li0/p;->h(Ljava/lang/String;Ljava/util/regex/Pattern;)J

    move-result-wide v1

    .line 158
    sget-object v5, Li0/p;->M:Ljava/util/regex/Pattern;

    .line 159
    invoke-static {v14, v5}, Li0/p;->h(Ljava/lang/String;Ljava/util/regex/Pattern;)J

    move-result-wide v71

    if-nez v76, :cond_3b

    const/16 v68, 0x0

    goto :goto_1a

    :cond_3b
    if-eqz v79, :cond_3c

    move-object/from16 v68, v79

    goto :goto_1a

    .line 160
    :cond_3c
    invoke-static/range {v51 .. v52}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v68, v5

    :goto_1a
    if-nez v41, :cond_3e

    .line 161
    invoke-virtual {v10}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3e

    .line 162
    invoke-virtual {v10}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v5

    const/4 v6, 0x0

    new-array v11, v6, [LV/i;

    invoke-interface {v5, v11}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [LV/i;

    .line 163
    new-instance v6, LV/j;

    const/4 v11, 0x1

    .line 164
    invoke-direct {v6, v12, v11, v5}, LV/j;-><init>(Ljava/lang/String;Z[LV/i;)V

    if-nez v38, :cond_3d

    .line 165
    invoke-static {v12, v5}, Li0/p;->b(Ljava/lang/String;[LV/i;)LV/j;

    move-result-object v38

    :cond_3d
    move-object/from16 v41, v6

    :cond_3e
    cmp-long v5, v1, v20

    if-eqz v5, :cond_40

    cmp-long v6, v71, v20

    if-eqz v6, :cond_3f

    goto :goto_1b

    :cond_3f
    move-object/from16 v6, v94

    goto :goto_1d

    .line 166
    :cond_40
    :goto_1b
    new-instance v6, Li0/e;

    if-eqz v5, :cond_41

    move-wide/from16 v69, v1

    goto :goto_1c

    :cond_41
    move-wide/from16 v69, v16

    :goto_1c
    const-wide/16 v61, 0x0

    const/16 v73, 0x0

    const/16 v74, 0x0

    const/16 v75, 0x1

    move-object/from16 v58, v6

    move-object/from16 v60, v85

    move/from16 v63, v81

    move-wide/from16 v64, v53

    move-object/from16 v66, v41

    move-object/from16 v67, v76

    .line 167
    invoke-direct/range {v58 .. v75}, Li0/e;-><init>(Ljava/lang/String;Li0/g;JIJLV/j;Ljava/lang/String;Ljava/lang/String;JJZZZ)V

    :goto_1d
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v5, v8

    move-object/from16 v80, v12

    goto/16 :goto_6

    .line 168
    :cond_42
    const-string v1, "#EXT-X-PART"

    invoke-virtual {v14, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4c

    if-nez v76, :cond_43

    const/16 v68, 0x0

    goto :goto_1e

    :cond_43
    if-eqz v79, :cond_44

    move-object/from16 v68, v79

    goto :goto_1e

    .line 169
    :cond_44
    invoke-static/range {v51 .. v52}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v68, v1

    .line 170
    :goto_1e
    invoke-static {v14, v2, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v59

    .line 171
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    sget-object v2, Li0/p;->t:Ljava/util/regex/Pattern;

    invoke-static {v14, v2, v1}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    mul-double v1, v1, v43

    double-to-long v1, v1

    .line 172
    sget-object v5, Li0/p;->c0:Ljava/util/regex/Pattern;

    .line 173
    invoke-static {v14, v5}, Li0/p;->f(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v5

    if-eqz v36, :cond_45

    .line 174
    invoke-interface/range {v93 .. v93}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_45

    const/4 v6, 0x1

    goto :goto_1f

    :cond_45
    const/4 v6, 0x0

    :goto_1f
    or-int v74, v5, v6

    .line 175
    sget-object v5, Li0/p;->d0:Ljava/util/regex/Pattern;

    invoke-static {v14, v5}, Li0/p;->f(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    move-result v73

    const/4 v0, 0x0

    .line 176
    invoke-static {v14, v13, v0, v4}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_46

    .line 177
    sget v6, LY/x;->a:I

    const/4 v6, -0x1

    .line 178
    invoke-virtual {v5, v11, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 179
    aget-object v11, v5, v6

    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v13

    .line 180
    array-length v6, v5

    const/4 v11, 0x1

    if-le v6, v11, :cond_47

    .line 181
    aget-object v5, v5, v11

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v88

    goto :goto_20

    :cond_46
    move-wide/from16 v13, v20

    :cond_47
    :goto_20
    cmp-long v5, v13, v20

    if-nez v5, :cond_48

    move-wide/from16 v88, v16

    :cond_48
    if-nez v41, :cond_4a

    .line 182
    invoke-virtual {v10}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4a

    .line 183
    invoke-virtual {v10}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v6

    const/4 v11, 0x0

    new-array v0, v11, [LV/i;

    invoke-interface {v6, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LV/i;

    .line 184
    new-instance v6, LV/j;

    const/4 v11, 0x1

    .line 185
    invoke-direct {v6, v12, v11, v0}, LV/j;-><init>(Ljava/lang/String;Z[LV/i;)V

    if-nez v38, :cond_49

    .line 186
    invoke-static {v12, v0}, Li0/p;->b(Ljava/lang/String;[LV/i;)LV/j;

    move-result-object v38

    :cond_49
    move-object/from16 v41, v6

    .line 187
    :cond_4a
    new-instance v0, Li0/e;

    move-object/from16 v58, v0

    const/16 v75, 0x0

    move-object/from16 v60, v85

    move-wide/from16 v61, v1

    move/from16 v63, v81

    move-wide/from16 v64, v53

    move-object/from16 v66, v41

    move-object/from16 v67, v76

    move-wide/from16 v69, v88

    move-wide/from16 v71, v13

    invoke-direct/range {v58 .. v75}, Li0/e;-><init>(Ljava/lang/String;Li0/g;JIJLV/j;Ljava/lang/String;Ljava/lang/String;JJZZZ)V

    move-object/from16 v11, v93

    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-long v53, v53, v1

    if-eqz v5, :cond_4b

    add-long v88, v88, v13

    :cond_4b
    :goto_21
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v5, v8

    move-object v8, v11

    move-object/from16 v80, v12

    move-object/from16 v13, v91

    move-object/from16 v9, v92

    goto/16 :goto_14

    :cond_4c
    move-object/from16 v11, v93

    .line 188
    const-string v0, "#"

    invoke-virtual {v14, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4b

    if-nez v76, :cond_4d

    const/4 v0, 0x0

    goto :goto_22

    :cond_4d
    if-eqz v79, :cond_4e

    move-object/from16 v0, v79

    goto :goto_22

    .line 189
    :cond_4e
    invoke-static/range {v51 .. v52}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    :goto_22
    add-long v1, v51, v47

    .line 190
    invoke-static {v14, v4}, Li0/p;->k(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v5

    .line 191
    invoke-virtual {v8, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Li0/g;

    cmp-long v13, v77, v20

    if-nez v13, :cond_4f

    move-wide/from16 v58, v16

    goto :goto_23

    :cond_4f
    if-eqz v84, :cond_50

    if-nez v85, :cond_50

    if-nez v6, :cond_50

    .line 192
    new-instance v6, Li0/g;

    const/16 v50, 0x0

    const-wide/16 v45, 0x0

    const/16 v49, 0x0

    move-object/from16 v43, v6

    move-object/from16 v44, v5

    move-wide/from16 v47, v39

    invoke-direct/range {v43 .. v50}, Li0/g;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;)V

    .line 193
    invoke-virtual {v8, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_50
    move-wide/from16 v58, v39

    :goto_23
    if-nez v41, :cond_51

    .line 194
    invoke-virtual {v10}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_51

    .line 195
    invoke-virtual {v10}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v14

    move-wide/from16 v60, v1

    const/4 v1, 0x0

    new-array v2, v1, [LV/i;

    invoke-interface {v14, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [LV/i;

    .line 196
    new-instance v14, LV/j;

    const/4 v1, 0x1

    .line 197
    invoke-direct {v14, v12, v1, v2}, LV/j;-><init>(Ljava/lang/String;Z[LV/i;)V

    if-nez v38, :cond_52

    .line 198
    invoke-static {v12, v2}, Li0/p;->b(Ljava/lang/String;[LV/i;)LV/j;

    move-result-object v38

    goto :goto_24

    :cond_51
    move-wide/from16 v60, v1

    move-object/from16 v14, v41

    .line 199
    :cond_52
    :goto_24
    new-instance v1, Li0/g;

    if-eqz v85, :cond_53

    move-object/from16 v41, v85

    goto :goto_25

    :cond_53
    move-object/from16 v41, v6

    :goto_25
    move-object/from16 v39, v1

    move-object/from16 v40, v5

    move-wide/from16 v43, v86

    move/from16 v45, v81

    move-wide/from16 v46, v82

    move-object/from16 v48, v14

    move-object/from16 v49, v76

    move-object/from16 v50, v0

    move-wide/from16 v51, v58

    move-wide/from16 v53, v77

    move-object/from16 v56, v11

    .line 200
    invoke-direct/range {v39 .. v56}, Li0/g;-><init>(Ljava/lang/String;Li0/g;Ljava/lang/String;JIJLV/j;Ljava/lang/String;Ljava/lang/String;JJZLjava/util/List;)V

    .line 201
    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-long v53, v82, v86

    .line 202
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz v13, :cond_54

    add-long v58, v58, v77

    :cond_54
    move-wide/from16 v39, v58

    move-object/from16 v1, p1

    move-object v5, v8

    move-object/from16 v80, v12

    move-object/from16 v41, v14

    move-wide/from16 v86, v16

    move-wide/from16 v77, v20

    move-wide/from16 v82, v53

    move-wide/from16 v51, v60

    move-object/from16 v13, v91

    move-object/from16 v42, v13

    move-object/from16 v9, v92

    move-object/from16 v6, v94

    const/16 v55, 0x0

    move-object v8, v0

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_55
    move-object/from16 v94, v6

    move-object v11, v8

    move-object/from16 v92, v9

    move-object/from16 v9, p3

    .line 203
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x0

    .line 204
    :goto_26
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v2, v1, :cond_5a

    .line 205
    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li0/f;

    .line 206
    iget-wide v4, v1, Li0/f;->b:J

    cmp-long v6, v4, v20

    if-nez v6, :cond_56

    .line 207
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v4

    int-to-long v4, v4

    add-long v4, v29, v4

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v6

    int-to-long v12, v6

    sub-long/2addr v4, v12

    .line 208
    :cond_56
    iget v6, v1, Li0/f;->c:I

    const/4 v8, -0x1

    if-ne v6, v8, :cond_59

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v10, v34, v12

    if-eqz v10, :cond_58

    .line 209
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_57

    invoke-static {v15}, LG1/q;->i(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Li0/g;

    iget-object v6, v6, Li0/g;->s:LG1/G;

    goto :goto_27

    :cond_57
    move-object v6, v11

    .line 210
    :goto_27
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/4 v10, 0x1

    sub-int/2addr v6, v10

    goto :goto_28

    :cond_58
    const/4 v10, 0x1

    goto :goto_28

    :cond_59
    const/4 v10, 0x1

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    .line 211
    :goto_28
    new-instance v14, Li0/f;

    iget-object v1, v1, Li0/f;->a:Landroid/net/Uri;

    invoke-direct {v14, v1, v4, v5, v6}, Li0/f;-><init>(Landroid/net/Uri;JI)V

    invoke-virtual {v0, v1, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/2addr v2, v10

    goto :goto_26

    :cond_5a
    const/4 v10, 0x1

    if-eqz v94, :cond_5b

    move-object/from16 v6, v94

    .line 212
    invoke-interface {v11, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 213
    :cond_5b
    new-instance v1, Li0/j;

    cmp-long v2, v25, v16

    if-eqz v2, :cond_5c

    const/16 v90, 0x1

    goto :goto_29

    :cond_5c
    const/16 v90, 0x0

    :goto_29
    move-object v6, v1

    move v7, v3

    move-object/from16 v93, v11

    move-object/from16 v8, p3

    move-object/from16 v9, v92

    move-wide/from16 v10, v22

    move/from16 v12, v24

    move-wide/from16 v13, v25

    move-object v2, v15

    move/from16 v15, v27

    move/from16 v16, v28

    move-wide/from16 v17, v29

    move/from16 v19, v31

    move-wide/from16 v20, v32

    move-wide/from16 v22, v34

    move/from16 v24, v36

    move/from16 v25, v37

    move/from16 v26, v90

    move-object/from16 v27, v38

    move-object/from16 v28, v2

    move-object/from16 v29, v93

    move-object/from16 v30, v57

    move-object/from16 v31, v0

    invoke-direct/range {v6 .. v31}, Li0/j;-><init>(ILjava/lang/String;Ljava/util/List;JZJZIJIJJZZZLV/j;Ljava/util/List;Ljava/util/List;Li0/i;Ljava/util/Map;)V

    return-object v1
.end method

.method public static e(LE/o;Ljava/lang/String;)Li0/m;
    .locals 37

    .line 1
    move-object/from16 v1, p1

    .line 2
    .line 3
    new-instance v5, Ljava/util/HashMap;

    .line 4
    .line 5
    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 6
    .line 7
    .line 8
    new-instance v11, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 11
    .line 12
    .line 13
    new-instance v6, Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 16
    .line 17
    .line 18
    new-instance v7, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .line 22
    .line 23
    new-instance v8, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    new-instance v9, Ljava/util/ArrayList;

    .line 29
    .line 30
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 31
    .line 32
    .line 33
    new-instance v10, Ljava/util/ArrayList;

    .line 34
    .line 35
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 36
    .line 37
    .line 38
    new-instance v12, Ljava/util/ArrayList;

    .line 39
    .line 40
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 41
    .line 42
    .line 43
    new-instance v13, Ljava/util/ArrayList;

    .line 44
    .line 45
    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 46
    .line 47
    .line 48
    new-instance v14, Ljava/util/ArrayList;

    .line 49
    .line 50
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 51
    .line 52
    .line 53
    const/16 v16, 0x0

    .line 54
    .line 55
    const/16 v17, 0x0

    .line 56
    .line 57
    :goto_0
    invoke-virtual/range {p0 .. p0}, LE/o;->B()Z

    .line 58
    .line 59
    .line 60
    move-result v18

    .line 61
    const-string v19, "application/x-mpegURL"

    .line 62
    .line 63
    sget-object v0, Li0/p;->Q:Ljava/util/regex/Pattern;

    .line 64
    .line 65
    sget-object v3, Li0/p;->V:Ljava/util/regex/Pattern;

    .line 66
    .line 67
    if-eqz v18, :cond_12

    .line 68
    .line 69
    invoke-virtual/range {p0 .. p0}, LE/o;->E()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    const-string v15, "#EXT"

    .line 74
    .line 75
    invoke-virtual {v2, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 76
    .line 77
    .line 78
    move-result v15

    .line 79
    if-eqz v15, :cond_0

    .line 80
    .line 81
    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    :cond_0
    const-string v15, "#EXT-X-I-FRAME-STREAM-INF"

    .line 85
    .line 86
    invoke-virtual {v2, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 87
    .line 88
    .line 89
    move-result v15

    .line 90
    const-string v4, "#EXT-X-DEFINE"

    .line 91
    .line 92
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 93
    .line 94
    .line 95
    move-result v4

    .line 96
    if-eqz v4, :cond_1

    .line 97
    .line 98
    invoke-static {v2, v3, v11}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    sget-object v3, Li0/p;->f0:Ljava/util/regex/Pattern;

    .line 103
    .line 104
    invoke-static {v2, v3, v11}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    invoke-virtual {v11, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    goto/16 :goto_3

    .line 112
    .line 113
    :cond_1
    const-string v3, "#EXT-X-INDEPENDENT-SEGMENTS"

    .line 114
    .line 115
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    move-result v3

    .line 119
    if-eqz v3, :cond_2

    .line 120
    .line 121
    move-object v2, v5

    .line 122
    move-object/from16 v33, v7

    .line 123
    .line 124
    move-object/from16 v32, v8

    .line 125
    .line 126
    move-object/from16 v31, v9

    .line 127
    .line 128
    move-object/from16 v29, v10

    .line 129
    .line 130
    move-object/from16 v34, v12

    .line 131
    .line 132
    move-object/from16 v21, v13

    .line 133
    .line 134
    move-object/from16 v30, v14

    .line 135
    .line 136
    const/16 v16, 0x1

    .line 137
    .line 138
    goto/16 :goto_b

    .line 139
    .line 140
    :cond_2
    const-string v3, "#EXT-X-MEDIA"

    .line 141
    .line 142
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 143
    .line 144
    .line 145
    move-result v3

    .line 146
    if-eqz v3, :cond_3

    .line 147
    .line 148
    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    goto :goto_3

    .line 152
    :cond_3
    const-string v3, "#EXT-X-SESSION-KEY"

    .line 153
    .line 154
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 155
    .line 156
    .line 157
    move-result v3

    .line 158
    if-eqz v3, :cond_6

    .line 159
    .line 160
    sget-object v0, Li0/p;->O:Ljava/util/regex/Pattern;

    .line 161
    .line 162
    const-string v3, "identity"

    .line 163
    .line 164
    invoke-static {v2, v0, v3, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v0

    .line 168
    invoke-static {v2, v0, v11}, Li0/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)LV/i;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    if-eqz v0, :cond_7

    .line 173
    .line 174
    sget-object v3, Li0/p;->N:Ljava/util/regex/Pattern;

    .line 175
    .line 176
    invoke-static {v2, v3, v11}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object v2

    .line 180
    const-string v3, "SAMPLE-AES-CENC"

    .line 181
    .line 182
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 183
    .line 184
    .line 185
    move-result v3

    .line 186
    if-nez v3, :cond_5

    .line 187
    .line 188
    const-string v3, "SAMPLE-AES-CTR"

    .line 189
    .line 190
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 191
    .line 192
    .line 193
    move-result v2

    .line 194
    if-eqz v2, :cond_4

    .line 195
    .line 196
    goto :goto_1

    .line 197
    :cond_4
    const-string v2, "cbcs"

    .line 198
    .line 199
    goto :goto_2

    .line 200
    :cond_5
    :goto_1
    const-string v2, "cenc"

    .line 201
    .line 202
    :goto_2
    new-instance v3, LV/j;

    .line 203
    .line 204
    const/4 v4, 0x1

    .line 205
    new-array v15, v4, [LV/i;

    .line 206
    .line 207
    const/16 v18, 0x0

    .line 208
    .line 209
    aput-object v0, v15, v18

    .line 210
    .line 211
    invoke-direct {v3, v2, v4, v15}, LV/j;-><init>(Ljava/lang/String;Z[LV/i;)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 215
    .line 216
    .line 217
    goto :goto_3

    .line 218
    :cond_6
    const-string v3, "#EXT-X-STREAM-INF"

    .line 219
    .line 220
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 221
    .line 222
    .line 223
    move-result v3

    .line 224
    if-nez v3, :cond_8

    .line 225
    .line 226
    if-eqz v15, :cond_7

    .line 227
    .line 228
    goto :goto_4

    .line 229
    :cond_7
    :goto_3
    move-object v2, v5

    .line 230
    move-object/from16 v33, v7

    .line 231
    .line 232
    move-object/from16 v32, v8

    .line 233
    .line 234
    move-object/from16 v31, v9

    .line 235
    .line 236
    move-object/from16 v29, v10

    .line 237
    .line 238
    move-object/from16 v34, v12

    .line 239
    .line 240
    move-object/from16 v21, v13

    .line 241
    .line 242
    move-object/from16 v30, v14

    .line 243
    .line 244
    goto/16 :goto_b

    .line 245
    .line 246
    :cond_8
    :goto_4
    const-string v3, "CLOSED-CAPTIONS=NONE"

    .line 247
    .line 248
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 249
    .line 250
    .line 251
    move-result v3

    .line 252
    or-int v17, v17, v3

    .line 253
    .line 254
    if-eqz v15, :cond_9

    .line 255
    .line 256
    const/16 v3, 0x4000

    .line 257
    .line 258
    goto :goto_5

    .line 259
    :cond_9
    const/4 v3, 0x0

    .line 260
    :goto_5
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    .line 261
    .line 262
    .line 263
    move-result-object v4

    .line 264
    move-object/from16 v21, v13

    .line 265
    .line 266
    sget-object v13, Li0/p;->n:Ljava/util/regex/Pattern;

    .line 267
    .line 268
    invoke-static {v2, v13, v4}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    .line 269
    .line 270
    .line 271
    move-result-object v4

    .line 272
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 273
    .line 274
    .line 275
    move-result v4

    .line 276
    sget-object v13, Li0/p;->i:Ljava/util/regex/Pattern;

    .line 277
    .line 278
    invoke-virtual {v13, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 279
    .line 280
    .line 281
    move-result-object v13

    .line 282
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    .line 283
    .line 284
    .line 285
    move-result v22

    .line 286
    if-eqz v22, :cond_a

    .line 287
    .line 288
    move-object/from16 v29, v10

    .line 289
    .line 290
    const/4 v10, 0x1

    .line 291
    invoke-virtual {v13, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 292
    .line 293
    .line 294
    move-result-object v13

    .line 295
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 296
    .line 297
    .line 298
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 299
    .line 300
    .line 301
    move-result v10

    .line 302
    goto :goto_6

    .line 303
    :cond_a
    move-object/from16 v29, v10

    .line 304
    .line 305
    const/4 v10, -0x1

    .line 306
    :goto_6
    sget-object v13, Li0/p;->p:Ljava/util/regex/Pattern;

    .line 307
    .line 308
    move-object/from16 v30, v14

    .line 309
    .line 310
    const/4 v14, 0x0

    .line 311
    invoke-static {v2, v13, v14, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object v13

    .line 315
    move-object/from16 v31, v9

    .line 316
    .line 317
    sget-object v9, Li0/p;->q:Ljava/util/regex/Pattern;

    .line 318
    .line 319
    invoke-static {v2, v9, v14, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 320
    .line 321
    .line 322
    move-result-object v9

    .line 323
    if-eqz v9, :cond_b

    .line 324
    .line 325
    sget v14, LY/x;->a:I

    .line 326
    .line 327
    const-string v14, "x"

    .line 328
    .line 329
    move-object/from16 v32, v8

    .line 330
    .line 331
    const/4 v8, -0x1

    .line 332
    invoke-virtual {v9, v14, v8}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 333
    .line 334
    .line 335
    move-result-object v9

    .line 336
    const/4 v8, 0x0

    .line 337
    aget-object v14, v9, v8

    .line 338
    .line 339
    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 340
    .line 341
    .line 342
    move-result v8

    .line 343
    const/4 v14, 0x1

    .line 344
    aget-object v9, v9, v14

    .line 345
    .line 346
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 347
    .line 348
    .line 349
    move-result v9

    .line 350
    if-lez v8, :cond_c

    .line 351
    .line 352
    if-gtz v9, :cond_d

    .line 353
    .line 354
    goto :goto_7

    .line 355
    :cond_b
    move-object/from16 v32, v8

    .line 356
    .line 357
    :cond_c
    :goto_7
    const/4 v8, -0x1

    .line 358
    const/4 v9, -0x1

    .line 359
    :cond_d
    sget-object v14, Li0/p;->r:Ljava/util/regex/Pattern;

    .line 360
    .line 361
    move-object/from16 v33, v7

    .line 362
    .line 363
    const/4 v7, 0x0

    .line 364
    invoke-static {v2, v14, v7, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 365
    .line 366
    .line 367
    move-result-object v14

    .line 368
    if-eqz v14, :cond_e

    .line 369
    .line 370
    invoke-static {v14}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 371
    .line 372
    .line 373
    move-result v14

    .line 374
    :goto_8
    move-object/from16 v34, v12

    .line 375
    .line 376
    goto :goto_9

    .line 377
    :cond_e
    const/high16 v14, -0x40800000    # -1.0f

    .line 378
    .line 379
    goto :goto_8

    .line 380
    :goto_9
    sget-object v12, Li0/p;->j:Ljava/util/regex/Pattern;

    .line 381
    .line 382
    invoke-static {v2, v12, v7, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 383
    .line 384
    .line 385
    move-result-object v12

    .line 386
    move-object/from16 v35, v5

    .line 387
    .line 388
    sget-object v5, Li0/p;->k:Ljava/util/regex/Pattern;

    .line 389
    .line 390
    invoke-static {v2, v5, v7, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 391
    .line 392
    .line 393
    move-result-object v5

    .line 394
    move-object/from16 v18, v5

    .line 395
    .line 396
    sget-object v5, Li0/p;->l:Ljava/util/regex/Pattern;

    .line 397
    .line 398
    invoke-static {v2, v5, v7, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 399
    .line 400
    .line 401
    move-result-object v5

    .line 402
    move-object/from16 v36, v5

    .line 403
    .line 404
    sget-object v5, Li0/p;->m:Ljava/util/regex/Pattern;

    .line 405
    .line 406
    invoke-static {v2, v5, v7, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 407
    .line 408
    .line 409
    move-result-object v5

    .line 410
    if-eqz v15, :cond_f

    .line 411
    .line 412
    invoke-static {v2, v0, v11}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    .line 413
    .line 414
    .line 415
    move-result-object v0

    .line 416
    invoke-static {v1, v0}, LY/l;->x(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 417
    .line 418
    .line 419
    move-result-object v0

    .line 420
    goto :goto_a

    .line 421
    :cond_f
    invoke-virtual/range {p0 .. p0}, LE/o;->B()Z

    .line 422
    .line 423
    .line 424
    move-result v0

    .line 425
    if-eqz v0, :cond_11

    .line 426
    .line 427
    invoke-virtual/range {p0 .. p0}, LE/o;->E()Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v0

    .line 431
    invoke-static {v0, v11}, Li0/p;->k(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 432
    .line 433
    .line 434
    move-result-object v0

    .line 435
    invoke-static {v1, v0}, LY/l;->x(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 436
    .line 437
    .line 438
    move-result-object v0

    .line 439
    :goto_a
    new-instance v2, LV/n;

    .line 440
    .line 441
    invoke-direct {v2}, LV/n;-><init>()V

    .line 442
    .line 443
    .line 444
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 445
    .line 446
    .line 447
    move-result v7

    .line 448
    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 449
    .line 450
    .line 451
    move-result-object v7

    .line 452
    iput-object v7, v2, LV/n;->a:Ljava/lang/String;

    .line 453
    .line 454
    invoke-static/range {v19 .. v19}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 455
    .line 456
    .line 457
    move-result-object v7

    .line 458
    iput-object v7, v2, LV/n;->l:Ljava/lang/String;

    .line 459
    .line 460
    iput-object v13, v2, LV/n;->j:Ljava/lang/String;

    .line 461
    .line 462
    iput v10, v2, LV/n;->h:I

    .line 463
    .line 464
    iput v4, v2, LV/n;->i:I

    .line 465
    .line 466
    iput v8, v2, LV/n;->t:I

    .line 467
    .line 468
    iput v9, v2, LV/n;->u:I

    .line 469
    .line 470
    iput v14, v2, LV/n;->v:F

    .line 471
    .line 472
    iput v3, v2, LV/n;->f:I

    .line 473
    .line 474
    new-instance v3, LV/o;

    .line 475
    .line 476
    invoke-direct {v3, v2}, LV/o;-><init>(LV/n;)V

    .line 477
    .line 478
    .line 479
    new-instance v2, Li0/l;

    .line 480
    .line 481
    move-object/from16 v22, v2

    .line 482
    .line 483
    move-object/from16 v23, v0

    .line 484
    .line 485
    move-object/from16 v24, v3

    .line 486
    .line 487
    move-object/from16 v25, v12

    .line 488
    .line 489
    move-object/from16 v26, v18

    .line 490
    .line 491
    move-object/from16 v27, v36

    .line 492
    .line 493
    move-object/from16 v28, v5

    .line 494
    .line 495
    invoke-direct/range {v22 .. v28}, Li0/l;-><init>(Landroid/net/Uri;LV/o;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    .line 497
    .line 498
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 499
    .line 500
    .line 501
    move-object/from16 v2, v35

    .line 502
    .line 503
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 504
    .line 505
    .line 506
    move-result-object v3

    .line 507
    check-cast v3, Ljava/util/ArrayList;

    .line 508
    .line 509
    if-nez v3, :cond_10

    .line 510
    .line 511
    new-instance v3, Ljava/util/ArrayList;

    .line 512
    .line 513
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 514
    .line 515
    .line 516
    invoke-virtual {v2, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 517
    .line 518
    .line 519
    :cond_10
    new-instance v0, Lh0/r;

    .line 520
    .line 521
    move-object/from16 v22, v0

    .line 522
    .line 523
    move/from16 v23, v10

    .line 524
    .line 525
    move/from16 v24, v4

    .line 526
    .line 527
    move-object/from16 v25, v12

    .line 528
    .line 529
    move-object/from16 v26, v18

    .line 530
    .line 531
    move-object/from16 v27, v36

    .line 532
    .line 533
    move-object/from16 v28, v5

    .line 534
    .line 535
    invoke-direct/range {v22 .. v28}, Lh0/r;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 536
    .line 537
    .line 538
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 539
    .line 540
    .line 541
    :goto_b
    move-object v5, v2

    .line 542
    move-object/from16 v13, v21

    .line 543
    .line 544
    move-object/from16 v10, v29

    .line 545
    .line 546
    move-object/from16 v14, v30

    .line 547
    .line 548
    move-object/from16 v9, v31

    .line 549
    .line 550
    move-object/from16 v8, v32

    .line 551
    .line 552
    move-object/from16 v7, v33

    .line 553
    .line 554
    move-object/from16 v12, v34

    .line 555
    .line 556
    goto/16 :goto_0

    .line 557
    .line 558
    :cond_11
    const-string v0, "#EXT-X-STREAM-INF must be followed by another line"

    .line 559
    .line 560
    invoke-static {v0}, LV/G;->b(Ljava/lang/String;)LV/G;

    .line 561
    .line 562
    .line 563
    move-result-object v0

    .line 564
    throw v0

    .line 565
    :cond_12
    move-object v2, v5

    .line 566
    move-object/from16 v33, v7

    .line 567
    .line 568
    move-object/from16 v32, v8

    .line 569
    .line 570
    move-object/from16 v31, v9

    .line 571
    .line 572
    move-object/from16 v29, v10

    .line 573
    .line 574
    move-object/from16 v34, v12

    .line 575
    .line 576
    move-object/from16 v21, v13

    .line 577
    .line 578
    move-object/from16 v30, v14

    .line 579
    .line 580
    new-instance v4, Ljava/util/ArrayList;

    .line 581
    .line 582
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 583
    .line 584
    .line 585
    new-instance v5, Ljava/util/HashSet;

    .line 586
    .line 587
    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 588
    .line 589
    .line 590
    const/4 v7, 0x0

    .line 591
    :goto_c
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 592
    .line 593
    .line 594
    move-result v8

    .line 595
    if-ge v7, v8, :cond_15

    .line 596
    .line 597
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 598
    .line 599
    .line 600
    move-result-object v8

    .line 601
    check-cast v8, Li0/l;

    .line 602
    .line 603
    iget-object v9, v8, Li0/l;->a:Landroid/net/Uri;

    .line 604
    .line 605
    invoke-virtual {v5, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 606
    .line 607
    .line 608
    move-result v9

    .line 609
    if-eqz v9, :cond_14

    .line 610
    .line 611
    iget-object v9, v8, Li0/l;->b:LV/o;

    .line 612
    .line 613
    iget-object v10, v9, LV/o;->l:LV/E;

    .line 614
    .line 615
    if-nez v10, :cond_13

    .line 616
    .line 617
    const/4 v10, 0x1

    .line 618
    goto :goto_d

    .line 619
    :cond_13
    const/4 v10, 0x0

    .line 620
    :goto_d
    invoke-static {v10}, LY/l;->i(Z)V

    .line 621
    .line 622
    .line 623
    new-instance v10, Lh0/s;

    .line 624
    .line 625
    iget-object v12, v8, Li0/l;->a:Landroid/net/Uri;

    .line 626
    .line 627
    invoke-virtual {v2, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 628
    .line 629
    .line 630
    move-result-object v12

    .line 631
    check-cast v12, Ljava/util/ArrayList;

    .line 632
    .line 633
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 634
    .line 635
    .line 636
    const/4 v13, 0x0

    .line 637
    invoke-direct {v10, v13, v13, v12}, Lh0/s;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 638
    .line 639
    .line 640
    new-instance v12, LV/E;

    .line 641
    .line 642
    const/4 v13, 0x1

    .line 643
    new-array v14, v13, [LV/D;

    .line 644
    .line 645
    const/4 v13, 0x0

    .line 646
    aput-object v10, v14, v13

    .line 647
    .line 648
    invoke-direct {v12, v14}, LV/E;-><init>([LV/D;)V

    .line 649
    .line 650
    .line 651
    invoke-virtual {v9}, LV/o;->a()LV/n;

    .line 652
    .line 653
    .line 654
    move-result-object v9

    .line 655
    iput-object v12, v9, LV/n;->k:LV/E;

    .line 656
    .line 657
    new-instance v10, LV/o;

    .line 658
    .line 659
    invoke-direct {v10, v9}, LV/o;-><init>(LV/n;)V

    .line 660
    .line 661
    .line 662
    new-instance v9, Li0/l;

    .line 663
    .line 664
    iget-object v12, v8, Li0/l;->e:Ljava/lang/String;

    .line 665
    .line 666
    iget-object v13, v8, Li0/l;->f:Ljava/lang/String;

    .line 667
    .line 668
    iget-object v14, v8, Li0/l;->a:Landroid/net/Uri;

    .line 669
    .line 670
    iget-object v15, v8, Li0/l;->c:Ljava/lang/String;

    .line 671
    .line 672
    iget-object v8, v8, Li0/l;->d:Ljava/lang/String;

    .line 673
    .line 674
    move-object/from16 v22, v9

    .line 675
    .line 676
    move-object/from16 v23, v14

    .line 677
    .line 678
    move-object/from16 v24, v10

    .line 679
    .line 680
    move-object/from16 v25, v15

    .line 681
    .line 682
    move-object/from16 v26, v8

    .line 683
    .line 684
    move-object/from16 v27, v12

    .line 685
    .line 686
    move-object/from16 v28, v13

    .line 687
    .line 688
    invoke-direct/range {v22 .. v28}, Li0/l;-><init>(Landroid/net/Uri;LV/o;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 689
    .line 690
    .line 691
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 692
    .line 693
    .line 694
    :cond_14
    const/4 v8, 0x1

    .line 695
    add-int/2addr v7, v8

    .line 696
    goto :goto_c

    .line 697
    :cond_15
    const/4 v2, 0x0

    .line 698
    const/4 v8, 0x0

    .line 699
    const/4 v14, 0x0

    .line 700
    :goto_e
    invoke-virtual/range {v34 .. v34}, Ljava/util/ArrayList;->size()I

    .line 701
    .line 702
    .line 703
    move-result v5

    .line 704
    if-ge v2, v5, :cond_34

    .line 705
    .line 706
    move-object/from16 v5, v34

    .line 707
    .line 708
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 709
    .line 710
    .line 711
    move-result-object v7

    .line 712
    check-cast v7, Ljava/lang/String;

    .line 713
    .line 714
    sget-object v9, Li0/p;->W:Ljava/util/regex/Pattern;

    .line 715
    .line 716
    invoke-static {v7, v9, v11}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    .line 717
    .line 718
    .line 719
    move-result-object v9

    .line 720
    invoke-static {v7, v3, v11}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    .line 721
    .line 722
    .line 723
    move-result-object v10

    .line 724
    new-instance v12, LV/n;

    .line 725
    .line 726
    invoke-direct {v12}, LV/n;-><init>()V

    .line 727
    .line 728
    .line 729
    new-instance v13, Ljava/lang/StringBuilder;

    .line 730
    .line 731
    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 732
    .line 733
    .line 734
    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 735
    .line 736
    .line 737
    const-string v15, ":"

    .line 738
    .line 739
    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 740
    .line 741
    .line 742
    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 743
    .line 744
    .line 745
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 746
    .line 747
    .line 748
    move-result-object v13

    .line 749
    iput-object v13, v12, LV/n;->a:Ljava/lang/String;

    .line 750
    .line 751
    iput-object v10, v12, LV/n;->b:Ljava/lang/String;

    .line 752
    .line 753
    invoke-static/range {v19 .. v19}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 754
    .line 755
    .line 756
    move-result-object v13

    .line 757
    iput-object v13, v12, LV/n;->l:Ljava/lang/String;

    .line 758
    .line 759
    sget-object v13, Li0/p;->a0:Ljava/util/regex/Pattern;

    .line 760
    .line 761
    invoke-static {v7, v13}, Li0/p;->f(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    .line 762
    .line 763
    .line 764
    move-result v13

    .line 765
    sget-object v15, Li0/p;->b0:Ljava/util/regex/Pattern;

    .line 766
    .line 767
    invoke-static {v7, v15}, Li0/p;->f(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    .line 768
    .line 769
    .line 770
    move-result v15

    .line 771
    if-eqz v15, :cond_16

    .line 772
    .line 773
    const/4 v15, 0x2

    .line 774
    or-int/2addr v13, v15

    .line 775
    :cond_16
    sget-object v15, Li0/p;->Z:Ljava/util/regex/Pattern;

    .line 776
    .line 777
    invoke-static {v7, v15}, Li0/p;->f(Ljava/lang/String;Ljava/util/regex/Pattern;)Z

    .line 778
    .line 779
    .line 780
    move-result v15

    .line 781
    if-eqz v15, :cond_17

    .line 782
    .line 783
    or-int/lit8 v13, v13, 0x4

    .line 784
    .line 785
    :cond_17
    iput v13, v12, LV/n;->e:I

    .line 786
    .line 787
    sget-object v13, Li0/p;->X:Ljava/util/regex/Pattern;

    .line 788
    .line 789
    const/4 v15, 0x0

    .line 790
    invoke-static {v7, v13, v15, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 791
    .line 792
    .line 793
    move-result-object v13

    .line 794
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 795
    .line 796
    .line 797
    move-result v15

    .line 798
    if-eqz v15, :cond_18

    .line 799
    .line 800
    move-object/from16 v22, v3

    .line 801
    .line 802
    const/4 v15, 0x0

    .line 803
    goto :goto_10

    .line 804
    :cond_18
    sget v15, LY/x;->a:I

    .line 805
    .line 806
    const-string v15, ","

    .line 807
    .line 808
    move-object/from16 v22, v3

    .line 809
    .line 810
    const/4 v3, -0x1

    .line 811
    invoke-virtual {v13, v15, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 812
    .line 813
    .line 814
    move-result-object v13

    .line 815
    const-string v15, "public.accessibility.describes-video"

    .line 816
    .line 817
    invoke-static {v13, v15}, LY/x;->k([Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 818
    .line 819
    .line 820
    move-result v15

    .line 821
    if-eqz v15, :cond_19

    .line 822
    .line 823
    const/16 v15, 0x200

    .line 824
    .line 825
    goto :goto_f

    .line 826
    :cond_19
    const/4 v15, 0x0

    .line 827
    :goto_f
    const-string v3, "public.accessibility.transcribes-spoken-dialog"

    .line 828
    .line 829
    invoke-static {v13, v3}, LY/x;->k([Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 830
    .line 831
    .line 832
    move-result v3

    .line 833
    if-eqz v3, :cond_1a

    .line 834
    .line 835
    or-int/lit16 v15, v15, 0x1000

    .line 836
    .line 837
    :cond_1a
    const-string v3, "public.accessibility.describes-music-and-sound"

    .line 838
    .line 839
    invoke-static {v13, v3}, LY/x;->k([Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 840
    .line 841
    .line 842
    move-result v3

    .line 843
    if-eqz v3, :cond_1b

    .line 844
    .line 845
    or-int/lit16 v15, v15, 0x400

    .line 846
    .line 847
    :cond_1b
    const-string v3, "public.easy-to-read"

    .line 848
    .line 849
    invoke-static {v13, v3}, LY/x;->k([Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 850
    .line 851
    .line 852
    move-result v3

    .line 853
    if-eqz v3, :cond_1c

    .line 854
    .line 855
    or-int/lit16 v3, v15, 0x2000

    .line 856
    .line 857
    move v15, v3

    .line 858
    :cond_1c
    :goto_10
    iput v15, v12, LV/n;->f:I

    .line 859
    .line 860
    sget-object v3, Li0/p;->U:Ljava/util/regex/Pattern;

    .line 861
    .line 862
    const/4 v13, 0x0

    .line 863
    invoke-static {v7, v3, v13, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 864
    .line 865
    .line 866
    move-result-object v3

    .line 867
    iput-object v3, v12, LV/n;->d:Ljava/lang/String;

    .line 868
    .line 869
    invoke-static {v7, v0, v13, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 870
    .line 871
    .line 872
    move-result-object v3

    .line 873
    if-nez v3, :cond_1d

    .line 874
    .line 875
    const/4 v3, 0x0

    .line 876
    goto :goto_11

    .line 877
    :cond_1d
    invoke-static {v1, v3}, LY/l;->x(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 878
    .line 879
    .line 880
    move-result-object v3

    .line 881
    :goto_11
    new-instance v13, LV/E;

    .line 882
    .line 883
    new-instance v15, Lh0/s;

    .line 884
    .line 885
    move-object/from16 v23, v0

    .line 886
    .line 887
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 888
    .line 889
    .line 890
    move-result-object v0

    .line 891
    invoke-direct {v15, v9, v10, v0}, Lh0/s;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 892
    .line 893
    .line 894
    const/4 v0, 0x1

    .line 895
    new-array v1, v0, [LV/D;

    .line 896
    .line 897
    const/4 v0, 0x0

    .line 898
    aput-object v15, v1, v0

    .line 899
    .line 900
    invoke-direct {v13, v1}, LV/E;-><init>([LV/D;)V

    .line 901
    .line 902
    .line 903
    sget-object v0, Li0/p;->S:Ljava/util/regex/Pattern;

    .line 904
    .line 905
    invoke-static {v7, v0, v11}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    .line 906
    .line 907
    .line 908
    move-result-object v0

    .line 909
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 910
    .line 911
    .line 912
    move-result v1

    .line 913
    sparse-switch v1, :sswitch_data_0

    .line 914
    .line 915
    .line 916
    :goto_12
    const/4 v0, -0x1

    .line 917
    goto :goto_13

    .line 918
    :sswitch_0
    const-string v1, "VIDEO"

    .line 919
    .line 920
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 921
    .line 922
    .line 923
    move-result v0

    .line 924
    if-nez v0, :cond_1e

    .line 925
    .line 926
    goto :goto_12

    .line 927
    :cond_1e
    const/4 v0, 0x3

    .line 928
    goto :goto_13

    .line 929
    :sswitch_1
    const-string v1, "AUDIO"

    .line 930
    .line 931
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 932
    .line 933
    .line 934
    move-result v0

    .line 935
    if-nez v0, :cond_1f

    .line 936
    .line 937
    goto :goto_12

    .line 938
    :cond_1f
    const/4 v0, 0x2

    .line 939
    goto :goto_13

    .line 940
    :sswitch_2
    const-string v1, "CLOSED-CAPTIONS"

    .line 941
    .line 942
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 943
    .line 944
    .line 945
    move-result v0

    .line 946
    if-nez v0, :cond_20

    .line 947
    .line 948
    goto :goto_12

    .line 949
    :cond_20
    const/4 v0, 0x1

    .line 950
    goto :goto_13

    .line 951
    :sswitch_3
    const-string v1, "SUBTITLES"

    .line 952
    .line 953
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 954
    .line 955
    .line 956
    move-result v0

    .line 957
    if-nez v0, :cond_21

    .line 958
    .line 959
    goto :goto_12

    .line 960
    :cond_21
    const/4 v0, 0x0

    .line 961
    :goto_13
    packed-switch v0, :pswitch_data_0

    .line 962
    .line 963
    .line 964
    :goto_14
    move-object/from16 v34, v5

    .line 965
    .line 966
    move-object/from16 v7, v31

    .line 967
    .line 968
    move-object/from16 v5, v32

    .line 969
    .line 970
    move-object/from16 v15, v33

    .line 971
    .line 972
    :goto_15
    const/4 v1, 0x3

    .line 973
    const/16 v20, 0x0

    .line 974
    .line 975
    goto/16 :goto_21

    .line 976
    .line 977
    :pswitch_0
    const/4 v0, 0x0

    .line 978
    :goto_16
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 979
    .line 980
    .line 981
    move-result v1

    .line 982
    if-ge v0, v1, :cond_23

    .line 983
    .line 984
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 985
    .line 986
    .line 987
    move-result-object v1

    .line 988
    check-cast v1, Li0/l;

    .line 989
    .line 990
    iget-object v7, v1, Li0/l;->c:Ljava/lang/String;

    .line 991
    .line 992
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 993
    .line 994
    .line 995
    move-result v7

    .line 996
    if-eqz v7, :cond_22

    .line 997
    .line 998
    goto :goto_17

    .line 999
    :cond_22
    const/4 v1, 0x1

    .line 1000
    add-int/2addr v0, v1

    .line 1001
    goto :goto_16

    .line 1002
    :cond_23
    const/4 v1, 0x0

    .line 1003
    :goto_17
    if-eqz v1, :cond_24

    .line 1004
    .line 1005
    iget-object v0, v1, Li0/l;->b:LV/o;

    .line 1006
    .line 1007
    iget-object v1, v0, LV/o;->k:Ljava/lang/String;

    .line 1008
    .line 1009
    const/4 v7, 0x2

    .line 1010
    invoke-static {v7, v1}, LY/x;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 1011
    .line 1012
    .line 1013
    move-result-object v1

    .line 1014
    iput-object v1, v12, LV/n;->j:Ljava/lang/String;

    .line 1015
    .line 1016
    invoke-static {v1}, LV/F;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 1017
    .line 1018
    .line 1019
    move-result-object v1

    .line 1020
    invoke-static {v1}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 1021
    .line 1022
    .line 1023
    move-result-object v1

    .line 1024
    iput-object v1, v12, LV/n;->m:Ljava/lang/String;

    .line 1025
    .line 1026
    iget v1, v0, LV/o;->u:I

    .line 1027
    .line 1028
    iput v1, v12, LV/n;->t:I

    .line 1029
    .line 1030
    iget v1, v0, LV/o;->v:I

    .line 1031
    .line 1032
    iput v1, v12, LV/n;->u:I

    .line 1033
    .line 1034
    iget v0, v0, LV/o;->w:F

    .line 1035
    .line 1036
    iput v0, v12, LV/n;->v:F

    .line 1037
    .line 1038
    :cond_24
    if-nez v3, :cond_25

    .line 1039
    .line 1040
    goto :goto_14

    .line 1041
    :cond_25
    iput-object v13, v12, LV/n;->k:LV/E;

    .line 1042
    .line 1043
    new-instance v0, Li0/k;

    .line 1044
    .line 1045
    new-instance v1, LV/o;

    .line 1046
    .line 1047
    invoke-direct {v1, v12}, LV/o;-><init>(LV/n;)V

    .line 1048
    .line 1049
    .line 1050
    invoke-direct {v0, v3, v1, v10}, Li0/k;-><init>(Landroid/net/Uri;LV/o;Ljava/lang/String;)V

    .line 1051
    .line 1052
    .line 1053
    move-object/from16 v15, v33

    .line 1054
    .line 1055
    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1056
    .line 1057
    .line 1058
    move-object/from16 v34, v5

    .line 1059
    .line 1060
    move-object/from16 v7, v31

    .line 1061
    .line 1062
    move-object/from16 v5, v32

    .line 1063
    .line 1064
    goto :goto_15

    .line 1065
    :pswitch_1
    move-object/from16 v15, v33

    .line 1066
    .line 1067
    const/4 v0, 0x0

    .line 1068
    :goto_18
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 1069
    .line 1070
    .line 1071
    move-result v1

    .line 1072
    if-ge v0, v1, :cond_27

    .line 1073
    .line 1074
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1075
    .line 1076
    .line 1077
    move-result-object v1

    .line 1078
    check-cast v1, Li0/l;

    .line 1079
    .line 1080
    move-object/from16 v34, v5

    .line 1081
    .line 1082
    iget-object v5, v1, Li0/l;->d:Ljava/lang/String;

    .line 1083
    .line 1084
    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1085
    .line 1086
    .line 1087
    move-result v5

    .line 1088
    if-eqz v5, :cond_26

    .line 1089
    .line 1090
    move-object v0, v1

    .line 1091
    const/4 v1, 0x1

    .line 1092
    goto :goto_19

    .line 1093
    :cond_26
    const/4 v1, 0x1

    .line 1094
    add-int/2addr v0, v1

    .line 1095
    move-object/from16 v5, v34

    .line 1096
    .line 1097
    goto :goto_18

    .line 1098
    :cond_27
    move-object/from16 v34, v5

    .line 1099
    .line 1100
    const/4 v1, 0x1

    .line 1101
    const/4 v0, 0x0

    .line 1102
    :goto_19
    if-eqz v0, :cond_28

    .line 1103
    .line 1104
    iget-object v5, v0, Li0/l;->b:LV/o;

    .line 1105
    .line 1106
    iget-object v5, v5, LV/o;->k:Ljava/lang/String;

    .line 1107
    .line 1108
    invoke-static {v1, v5}, LY/x;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 1109
    .line 1110
    .line 1111
    move-result-object v5

    .line 1112
    iput-object v5, v12, LV/n;->j:Ljava/lang/String;

    .line 1113
    .line 1114
    invoke-static {v5}, LV/F;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 1115
    .line 1116
    .line 1117
    move-result-object v1

    .line 1118
    goto :goto_1a

    .line 1119
    :cond_28
    const/4 v1, 0x0

    .line 1120
    :goto_1a
    sget-object v5, Li0/p;->o:Ljava/util/regex/Pattern;

    .line 1121
    .line 1122
    const/4 v9, 0x0

    .line 1123
    invoke-static {v7, v5, v9, v11}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 1124
    .line 1125
    .line 1126
    move-result-object v5

    .line 1127
    if-eqz v5, :cond_29

    .line 1128
    .line 1129
    sget v7, LY/x;->a:I

    .line 1130
    .line 1131
    const-string v7, "/"

    .line 1132
    .line 1133
    const/4 v9, 0x2

    .line 1134
    invoke-virtual {v5, v7, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 1135
    .line 1136
    .line 1137
    move-result-object v7

    .line 1138
    const/16 v20, 0x0

    .line 1139
    .line 1140
    aget-object v7, v7, v20

    .line 1141
    .line 1142
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 1143
    .line 1144
    .line 1145
    move-result v7

    .line 1146
    iput v7, v12, LV/n;->B:I

    .line 1147
    .line 1148
    const-string v7, "audio/eac3"

    .line 1149
    .line 1150
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1151
    .line 1152
    .line 1153
    move-result v7

    .line 1154
    if-eqz v7, :cond_2a

    .line 1155
    .line 1156
    const-string v7, "/JOC"

    .line 1157
    .line 1158
    invoke-virtual {v5, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 1159
    .line 1160
    .line 1161
    move-result v5

    .line 1162
    if-eqz v5, :cond_2a

    .line 1163
    .line 1164
    const-string v1, "ec+3"

    .line 1165
    .line 1166
    iput-object v1, v12, LV/n;->j:Ljava/lang/String;

    .line 1167
    .line 1168
    const-string v1, "audio/eac3-joc"

    .line 1169
    .line 1170
    goto :goto_1b

    .line 1171
    :cond_29
    const/16 v20, 0x0

    .line 1172
    .line 1173
    :cond_2a
    :goto_1b
    invoke-static {v1}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 1174
    .line 1175
    .line 1176
    move-result-object v1

    .line 1177
    iput-object v1, v12, LV/n;->m:Ljava/lang/String;

    .line 1178
    .line 1179
    if-eqz v3, :cond_2c

    .line 1180
    .line 1181
    iput-object v13, v12, LV/n;->k:LV/E;

    .line 1182
    .line 1183
    new-instance v0, Li0/k;

    .line 1184
    .line 1185
    new-instance v1, LV/o;

    .line 1186
    .line 1187
    invoke-direct {v1, v12}, LV/o;-><init>(LV/n;)V

    .line 1188
    .line 1189
    .line 1190
    invoke-direct {v0, v3, v1, v10}, Li0/k;-><init>(Landroid/net/Uri;LV/o;Ljava/lang/String;)V

    .line 1191
    .line 1192
    .line 1193
    move-object/from16 v5, v32

    .line 1194
    .line 1195
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1196
    .line 1197
    .line 1198
    :cond_2b
    move-object/from16 v7, v31

    .line 1199
    .line 1200
    const/4 v1, 0x3

    .line 1201
    goto/16 :goto_21

    .line 1202
    .line 1203
    :cond_2c
    move-object/from16 v5, v32

    .line 1204
    .line 1205
    if-eqz v0, :cond_2b

    .line 1206
    .line 1207
    new-instance v8, LV/o;

    .line 1208
    .line 1209
    invoke-direct {v8, v12}, LV/o;-><init>(LV/n;)V

    .line 1210
    .line 1211
    .line 1212
    :goto_1c
    move-object/from16 v7, v31

    .line 1213
    .line 1214
    const/4 v0, 0x1

    .line 1215
    const/4 v1, 0x3

    .line 1216
    goto/16 :goto_22

    .line 1217
    .line 1218
    :pswitch_2
    move-object/from16 v34, v5

    .line 1219
    .line 1220
    move-object/from16 v5, v32

    .line 1221
    .line 1222
    move-object/from16 v15, v33

    .line 1223
    .line 1224
    const/16 v20, 0x0

    .line 1225
    .line 1226
    sget-object v0, Li0/p;->Y:Ljava/util/regex/Pattern;

    .line 1227
    .line 1228
    invoke-static {v7, v0, v11}, Li0/p;->j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;

    .line 1229
    .line 1230
    .line 1231
    move-result-object v0

    .line 1232
    const-string v1, "CC"

    .line 1233
    .line 1234
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 1235
    .line 1236
    .line 1237
    move-result v1

    .line 1238
    if-eqz v1, :cond_2d

    .line 1239
    .line 1240
    const/4 v1, 0x2

    .line 1241
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1242
    .line 1243
    .line 1244
    move-result-object v0

    .line 1245
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 1246
    .line 1247
    .line 1248
    move-result v0

    .line 1249
    const-string v3, "application/cea-608"

    .line 1250
    .line 1251
    goto :goto_1d

    .line 1252
    :cond_2d
    const/4 v1, 0x2

    .line 1253
    const/4 v3, 0x7

    .line 1254
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1255
    .line 1256
    .line 1257
    move-result-object v0

    .line 1258
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 1259
    .line 1260
    .line 1261
    move-result v0

    .line 1262
    const-string v3, "application/cea-708"

    .line 1263
    .line 1264
    :goto_1d
    if-nez v14, :cond_2e

    .line 1265
    .line 1266
    new-instance v14, Ljava/util/ArrayList;

    .line 1267
    .line 1268
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 1269
    .line 1270
    .line 1271
    :cond_2e
    invoke-static {v3}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 1272
    .line 1273
    .line 1274
    move-result-object v3

    .line 1275
    iput-object v3, v12, LV/n;->m:Ljava/lang/String;

    .line 1276
    .line 1277
    iput v0, v12, LV/n;->G:I

    .line 1278
    .line 1279
    new-instance v0, LV/o;

    .line 1280
    .line 1281
    invoke-direct {v0, v12}, LV/o;-><init>(LV/n;)V

    .line 1282
    .line 1283
    .line 1284
    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1285
    .line 1286
    .line 1287
    goto :goto_1c

    .line 1288
    :pswitch_3
    move-object/from16 v34, v5

    .line 1289
    .line 1290
    move-object/from16 v5, v32

    .line 1291
    .line 1292
    move-object/from16 v15, v33

    .line 1293
    .line 1294
    const/4 v1, 0x2

    .line 1295
    const/16 v20, 0x0

    .line 1296
    .line 1297
    const/4 v7, 0x0

    .line 1298
    :goto_1e
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 1299
    .line 1300
    .line 1301
    move-result v0

    .line 1302
    if-ge v7, v0, :cond_30

    .line 1303
    .line 1304
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1305
    .line 1306
    .line 1307
    move-result-object v0

    .line 1308
    check-cast v0, Li0/l;

    .line 1309
    .line 1310
    iget-object v1, v0, Li0/l;->e:Ljava/lang/String;

    .line 1311
    .line 1312
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1313
    .line 1314
    .line 1315
    move-result v1

    .line 1316
    if-eqz v1, :cond_2f

    .line 1317
    .line 1318
    goto :goto_1f

    .line 1319
    :cond_2f
    const/4 v0, 0x1

    .line 1320
    add-int/2addr v7, v0

    .line 1321
    const/4 v1, 0x2

    .line 1322
    goto :goto_1e

    .line 1323
    :cond_30
    const/4 v0, 0x0

    .line 1324
    :goto_1f
    if-eqz v0, :cond_31

    .line 1325
    .line 1326
    iget-object v0, v0, Li0/l;->b:LV/o;

    .line 1327
    .line 1328
    iget-object v0, v0, LV/o;->k:Ljava/lang/String;

    .line 1329
    .line 1330
    const/4 v1, 0x3

    .line 1331
    invoke-static {v1, v0}, LY/x;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 1332
    .line 1333
    .line 1334
    move-result-object v0

    .line 1335
    iput-object v0, v12, LV/n;->j:Ljava/lang/String;

    .line 1336
    .line 1337
    invoke-static {v0}, LV/F;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 1338
    .line 1339
    .line 1340
    move-result-object v0

    .line 1341
    goto :goto_20

    .line 1342
    :cond_31
    const/4 v1, 0x3

    .line 1343
    const/4 v0, 0x0

    .line 1344
    :goto_20
    if-nez v0, :cond_32

    .line 1345
    .line 1346
    const-string v0, "text/vtt"

    .line 1347
    .line 1348
    :cond_32
    invoke-static {v0}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 1349
    .line 1350
    .line 1351
    move-result-object v0

    .line 1352
    iput-object v0, v12, LV/n;->m:Ljava/lang/String;

    .line 1353
    .line 1354
    iput-object v13, v12, LV/n;->k:LV/E;

    .line 1355
    .line 1356
    if-eqz v3, :cond_33

    .line 1357
    .line 1358
    new-instance v0, Li0/k;

    .line 1359
    .line 1360
    new-instance v7, LV/o;

    .line 1361
    .line 1362
    invoke-direct {v7, v12}, LV/o;-><init>(LV/n;)V

    .line 1363
    .line 1364
    .line 1365
    invoke-direct {v0, v3, v7, v10}, Li0/k;-><init>(Landroid/net/Uri;LV/o;Ljava/lang/String;)V

    .line 1366
    .line 1367
    .line 1368
    move-object/from16 v7, v31

    .line 1369
    .line 1370
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1371
    .line 1372
    .line 1373
    goto :goto_21

    .line 1374
    :cond_33
    move-object/from16 v7, v31

    .line 1375
    .line 1376
    const-string v0, "HlsPlaylistParser"

    .line 1377
    .line 1378
    const-string v3, "EXT-X-MEDIA tag with missing mandatory URI attribute: skipping"

    .line 1379
    .line 1380
    invoke-static {v0, v3}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 1381
    .line 1382
    .line 1383
    :goto_21
    const/4 v0, 0x1

    .line 1384
    :goto_22
    add-int/2addr v2, v0

    .line 1385
    move-object/from16 v1, p1

    .line 1386
    .line 1387
    move-object/from16 v32, v5

    .line 1388
    .line 1389
    move-object/from16 v31, v7

    .line 1390
    .line 1391
    move-object/from16 v33, v15

    .line 1392
    .line 1393
    move-object/from16 v3, v22

    .line 1394
    .line 1395
    move-object/from16 v0, v23

    .line 1396
    .line 1397
    goto/16 :goto_e

    .line 1398
    .line 1399
    :cond_34
    move-object/from16 v7, v31

    .line 1400
    .line 1401
    move-object/from16 v5, v32

    .line 1402
    .line 1403
    move-object/from16 v15, v33

    .line 1404
    .line 1405
    if-eqz v17, :cond_35

    .line 1406
    .line 1407
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 1408
    .line 1409
    .line 1410
    move-result-object v0

    .line 1411
    move-object v9, v0

    .line 1412
    goto :goto_23

    .line 1413
    :cond_35
    move-object v9, v14

    .line 1414
    :goto_23
    new-instance v13, Li0/m;

    .line 1415
    .line 1416
    move-object v0, v13

    .line 1417
    move-object/from16 v1, p1

    .line 1418
    .line 1419
    move-object/from16 v2, v30

    .line 1420
    .line 1421
    move-object v3, v4

    .line 1422
    move-object v4, v15

    .line 1423
    move-object v6, v7

    .line 1424
    move-object/from16 v7, v29

    .line 1425
    .line 1426
    move/from16 v10, v16

    .line 1427
    .line 1428
    move-object/from16 v12, v21

    .line 1429
    .line 1430
    invoke-direct/range {v0 .. v12}, Li0/m;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;LV/o;Ljava/util/List;ZLjava/util/Map;Ljava/util/List;)V

    .line 1431
    .line 1432
    .line 1433
    return-object v13

    .line 1434
    nop

    .line 1435
    :sswitch_data_0
    .sparse-switch
        -0x392db8c5 -> :sswitch_3
        -0x13dc6572 -> :sswitch_2
        0x3bba3b6 -> :sswitch_1
        0x4de1c5b -> :sswitch_0
    .end sparse-switch

    .line 1436
    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    .line 1442
    .line 1443
    .line 1444
    .line 1445
    .line 1446
    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    .line 1452
    .line 1453
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static f(Ljava/lang/String;Ljava/util/regex/Pattern;)Z
    .locals 0

    .line 1
    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    const/4 p1, 0x1

    .line 12
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    const-string p1, "YES"

    .line 17
    .line 18
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    return p0

    .line 23
    :cond_0
    const/4 p0, 0x0

    .line 24
    return p0
.end method

.method public static g(Ljava/lang/String;Ljava/util/regex/Pattern;)D
    .locals 0

    .line 1
    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    const/4 p1, 0x1

    .line 12
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    .line 20
    .line 21
    .line 22
    move-result-wide p0

    .line 23
    return-wide p0

    .line 24
    :cond_0
    const-wide/high16 p0, -0x3c20000000000000L    # -9.223372036854776E18

    .line 25
    .line 26
    return-wide p0
.end method

.method public static h(Ljava/lang/String;Ljava/util/regex/Pattern;)J
    .locals 0

    .line 1
    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    const/4 p1, 0x1

    .line 12
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 20
    .line 21
    .line 22
    move-result-wide p0

    .line 23
    return-wide p0

    .line 24
    :cond_0
    const-wide/16 p0, -0x1

    .line 25
    .line 26
    return-wide p0
.end method

.method public static i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    const/4 p1, 0x1

    .line 12
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p2

    .line 16
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    :cond_0
    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    if-nez p0, :cond_2

    .line 24
    .line 25
    if-nez p2, :cond_1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_1
    invoke-static {p2, p3}, Li0/p;->k(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p2

    .line 32
    :cond_2
    :goto_0
    return-object p2
.end method

.method public static j(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/Map;)Ljava/lang/String;
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {p0, p1, v0, p2}, Li0/p;->i(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 3
    .line 4
    .line 5
    move-result-object p2

    .line 6
    if-eqz p2, :cond_0

    .line 7
    .line 8
    return-object p2

    .line 9
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v0, "Couldn\'t match "

    .line 12
    .line 13
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/util/regex/Pattern;->pattern()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string p1, " in "

    .line 24
    .line 25
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-static {p0}, LV/G;->b(Ljava/lang/String;)LV/G;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    throw p0
.end method

.method public static k(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 3

    .line 1
    sget-object v0, Li0/p;->h0:Ljava/util/regex/Pattern;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    new-instance v0, Ljava/lang/StringBuffer;

    .line 8
    .line 9
    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 10
    .line 11
    .line 12
    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_1

    .line 17
    .line 18
    const/4 v1, 0x1

    .line 19
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    if-eqz v2, :cond_0

    .line 28
    .line 29
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    check-cast v1, Ljava/lang/String;

    .line 34
    .line 35
    invoke-static {v1}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-virtual {p0, v0, v1}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuffer;Ljava/lang/String;)Ljava/util/regex/Matcher;

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_1
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    return-object p0
.end method


# virtual methods
.method public final v(Landroid/net/Uri;La0/j;)Li0/n;
    .locals 6

    .line 1
    new-instance v0, Ljava/io/BufferedReader;

    .line 2
    .line 3
    new-instance v1, Ljava/io/InputStreamReader;

    .line 4
    .line 5
    invoke-direct {v1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 6
    .line 7
    .line 8
    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 9
    .line 10
    .line 11
    new-instance p2, Ljava/util/ArrayDeque;

    .line 12
    .line 13
    invoke-direct {p2}, Ljava/util/ArrayDeque;-><init>()V

    .line 14
    .line 15
    .line 16
    :try_start_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    const/16 v2, 0xef

    .line 21
    .line 22
    const/4 v3, 0x0

    .line 23
    if-ne v1, v2, :cond_1

    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    const/16 v2, 0xbb

    .line 30
    .line 31
    if-ne v1, v2, :cond_6

    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    const/16 v2, 0xbf

    .line 38
    .line 39
    if-eq v1, v2, :cond_0

    .line 40
    .line 41
    goto :goto_3

    .line 42
    :cond_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    :cond_1
    :goto_0
    const/4 v2, -0x1

    .line 47
    if-eq v1, v2, :cond_2

    .line 48
    .line 49
    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(I)Z

    .line 50
    .line 51
    .line 52
    move-result v4

    .line 53
    if-eqz v4, :cond_2

    .line 54
    .line 55
    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    .line 56
    .line 57
    .line 58
    move-result v1

    .line 59
    goto :goto_0

    .line 60
    :cond_2
    const/4 v4, 0x0

    .line 61
    :goto_1
    const/4 v5, 0x7

    .line 62
    if-ge v4, v5, :cond_4

    .line 63
    .line 64
    const-string v5, "#EXTM3U"

    .line 65
    .line 66
    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    .line 67
    .line 68
    .line 69
    move-result v5

    .line 70
    if-eq v1, v5, :cond_3

    .line 71
    .line 72
    goto :goto_3

    .line 73
    :cond_3
    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    .line 74
    .line 75
    .line 76
    move-result v1

    .line 77
    add-int/lit8 v4, v4, 0x1

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_4
    :goto_2
    if-eq v1, v2, :cond_5

    .line 81
    .line 82
    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(I)Z

    .line 83
    .line 84
    .line 85
    move-result v3

    .line 86
    if-eqz v3, :cond_5

    .line 87
    .line 88
    invoke-static {v1}, LY/x;->J(I)Z

    .line 89
    .line 90
    .line 91
    move-result v3

    .line 92
    if-nez v3, :cond_5

    .line 93
    .line 94
    invoke-virtual {v0}, Ljava/io/BufferedReader;->read()I

    .line 95
    .line 96
    .line 97
    move-result v1

    .line 98
    goto :goto_2

    .line 99
    :cond_5
    invoke-static {v1}, LY/x;->J(I)Z

    .line 100
    .line 101
    .line 102
    move-result v3

    .line 103
    :cond_6
    :goto_3
    if-eqz v3, :cond_c

    .line 104
    .line 105
    :goto_4
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    if-eqz v1, :cond_b

    .line 110
    .line 111
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v1

    .line 115
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 116
    .line 117
    .line 118
    move-result v2

    .line 119
    if-eqz v2, :cond_7

    .line 120
    .line 121
    goto :goto_4

    .line 122
    :cond_7
    const-string v2, "#EXT-X-STREAM-INF"

    .line 123
    .line 124
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 125
    .line 126
    .line 127
    move-result v2

    .line 128
    if-eqz v2, :cond_8

    .line 129
    .line 130
    invoke-virtual {p2, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    new-instance v1, LE/o;

    .line 134
    .line 135
    invoke-direct {v1, p2, v0}, LE/o;-><init>(Ljava/util/ArrayDeque;Ljava/io/BufferedReader;)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object p1

    .line 142
    invoke-static {v1, p1}, Li0/p;->e(LE/o;Ljava/lang/String;)Li0/m;

    .line 143
    .line 144
    .line 145
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    :goto_5
    invoke-static {v0}, LY/x;->g(Ljava/io/Closeable;)V

    .line 147
    .line 148
    .line 149
    goto :goto_7

    .line 150
    :catchall_0
    move-exception p1

    .line 151
    goto :goto_8

    .line 152
    :cond_8
    :try_start_1
    const-string v2, "#EXT-X-TARGETDURATION"

    .line 153
    .line 154
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 155
    .line 156
    .line 157
    move-result v2

    .line 158
    if-nez v2, :cond_a

    .line 159
    .line 160
    const-string v2, "#EXT-X-MEDIA-SEQUENCE"

    .line 161
    .line 162
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 163
    .line 164
    .line 165
    move-result v2

    .line 166
    if-nez v2, :cond_a

    .line 167
    .line 168
    const-string v2, "#EXTINF"

    .line 169
    .line 170
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 171
    .line 172
    .line 173
    move-result v2

    .line 174
    if-nez v2, :cond_a

    .line 175
    .line 176
    const-string v2, "#EXT-X-KEY"

    .line 177
    .line 178
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 179
    .line 180
    .line 181
    move-result v2

    .line 182
    if-nez v2, :cond_a

    .line 183
    .line 184
    const-string v2, "#EXT-X-BYTERANGE"

    .line 185
    .line 186
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 187
    .line 188
    .line 189
    move-result v2

    .line 190
    if-nez v2, :cond_a

    .line 191
    .line 192
    const-string v2, "#EXT-X-DISCONTINUITY"

    .line 193
    .line 194
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 195
    .line 196
    .line 197
    move-result v2

    .line 198
    if-nez v2, :cond_a

    .line 199
    .line 200
    const-string v2, "#EXT-X-DISCONTINUITY-SEQUENCE"

    .line 201
    .line 202
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result v2

    .line 206
    if-nez v2, :cond_a

    .line 207
    .line 208
    const-string v2, "#EXT-X-ENDLIST"

    .line 209
    .line 210
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    move-result v2

    .line 214
    if-eqz v2, :cond_9

    .line 215
    .line 216
    goto :goto_6

    .line 217
    :cond_9
    invoke-virtual {p2, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 218
    .line 219
    .line 220
    goto :goto_4

    .line 221
    :cond_a
    :goto_6
    invoke-virtual {p2, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 222
    .line 223
    .line 224
    iget-object v1, p0, Li0/p;->g:Li0/m;

    .line 225
    .line 226
    iget-object v2, p0, Li0/p;->h:Li0/j;

    .line 227
    .line 228
    new-instance v3, LE/o;

    .line 229
    .line 230
    invoke-direct {v3, p2, v0}, LE/o;-><init>(Ljava/util/ArrayDeque;Ljava/io/BufferedReader;)V

    .line 231
    .line 232
    .line 233
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    move-result-object p1

    .line 237
    invoke-static {v1, v2, v3, p1}, Li0/p;->d(Li0/m;Li0/j;LE/o;Ljava/lang/String;)Li0/j;

    .line 238
    .line 239
    .line 240
    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 241
    goto :goto_5

    .line 242
    :goto_7
    return-object p1

    .line 243
    :cond_b
    invoke-static {v0}, LY/x;->g(Ljava/io/Closeable;)V

    .line 244
    .line 245
    .line 246
    const-string p1, "Failed to parse the playlist, could not identify any tags."

    .line 247
    .line 248
    invoke-static {p1}, LV/G;->b(Ljava/lang/String;)LV/G;

    .line 249
    .line 250
    .line 251
    move-result-object p1

    .line 252
    throw p1

    .line 253
    :cond_c
    :try_start_2
    const-string p1, "Input does not start with the #EXTM3U header."

    .line 254
    .line 255
    invoke-static {p1}, LV/G;->b(Ljava/lang/String;)LV/G;

    .line 256
    .line 257
    .line 258
    move-result-object p1

    .line 259
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 260
    :goto_8
    invoke-static {v0}, LY/x;->g(Ljava/io/Closeable;)V

    .line 261
    .line 262
    .line 263
    throw p1
.end method
