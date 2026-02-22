;;; fontease.el --- Font configuration and management for Emacs -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Helia Luo

;; Author: Helia Luo <helia_zh_luo@163.com>
;; Version: 0.1.0
;; Package-Requires: ((emacs "29"))
;; Keywords: faces, fonts
;; URL: https://github.com/HeliaLuo/FontEase
;; Compatibility: GNU Emacs 29+

;; This file is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation; either version 3, or (at your option)
;; any later version.

;; This file is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with GNU Emacs.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; FontEase provides comprehensive font configuration for Emacs,
;; including CJK, emoji, monospace, and variable pitch support.
;;
;; To use:
;;   (require 'fontease)
;;   (fontease-setup)  ; or call (font-ease-font-settings) directly

;;; Code:

(defun fontease-setup ()
    "Initialize FontEase font configuration.
This function applies all font settings and should be called after loading the package."
    (interactive)
    (font-ease-font-settings))

(defun font-ease-font-installed-p (font-name)
    "Check if font with FONT-NAME is available."
    (find-font (font-spec :name font-name)))

(defgroup font-ease nil
    "Custom font settings for Emacs."
    :group 'faces
    :prefix "font-ease-")

(defcustom font-ease-default-font (font-spec :family "IosevkaTerm NFM")
    "The default font to use in Emacs."
    :type 'font
    :group 'font-ease)

(defcustom font-ease-org-table-font-family ""
    "The font family to use for Org mode tables."
    :type 'string
    :group 'font-ease)

(defcustom font-ease-default-size 20
    "The default font size to use in Emacs."
    :type 'integer
    :group 'font-ease)

(defcustom font-ease-default-scale 1.0
    "The default font scale factor to use in Emacs.
This value is used to scale the font size relative to the base size."
    :type 'float
    :group 'font-ease)

(defcustom font-ease-enable-variable-font nil
    "Enable variable pitch font support."
    :type 'boolean
    :group 'font-ease)

(defcustom font-ease-variable-font (font-spec :family "Atkinson Hyperlegible")
    "The variable pitch font to use in Emacs."
    :type 'font
    :group 'font-ease)

(defcustom font-ease-use-default-keybindings nil
    "Use default key bindings for font size adjustment."
    :type 'boolean
    :group 'font-ease)

(defvar font-ease-font-step 5)

(defcustom my-font-ease-face-font-rescale-alist nil
    "Additional font rescale alist for user customization."
    :type 'alist
    :group 'font-ease)

(defvar font-ease-face-font-rescale-alist
    '(
      ("Apple Color Emoji"      . 0.91)
      ("DengXian"               . 1.2);等线
      ("EmojiOne Color"         . 1.0)
      ("FZBaoSong-Z04S"         . 1.2);方正报宋简体
      ("FZBaoSong-Z04T"         . 1.2);方正报宋繁体
      ("FZBeiWeiKaiShu-S19S"    . 1.2);;方正北魏楷书简体
      ("FZBeiWeiKaiShu-S19S"    . 1.2);方正北魏楷书简体
      ("FZBeiWeiKaiShu-Z15T"    . 1.2);方正北魏楷书繁体
      ("FZCaiYun-M09S"          . 1.2);方正彩云简体
      ("FZCaiYun-M09T"          . 1.2);方正彩云繁体
      ("FZChaoCuHei-M10S"       . 1.2);方正超粗黑简体
      ("FZChaoCuHei-M10T"       . 1.2);方正超粗黑繁体
      ("FZCuHei-B03T"           . 1.2);方正粗黑繁体
      ("FZCuQian-M17S"          . 1.2);方正粗倩简体
      ("FZCuQian-M17T"          . 1.2);方正粗倩繁体
      ("FZCuSong-B09S"          . 1.2);方正粗宋简体
      ("FZCuSong-B09T"          . 1.2);方正粗宋繁体
      ("FZCuYuan-M03S"          . 1.2);方正粗圆简体
      ("FZCuYuan-M03T"          . 1.2);方正粗圆繁体
      ("FZDaBiaoSong-B06S"      . 1.2);方正大标宋简体
      ("FZDaBiaoSong-B06T"      . 1.2);方正大标宋繁体
      ("FZDaHei-B02S"           . 1.2);方正大黑简体
      ("FZDaHei-B02T"           . 1.2);方正大黑繁体
      ("FZFangSong-Z02S"        . 1.2);方正仿宋简体
      ("FZFangSong-Z02T"        . 1.2);方正仿宋繁体
      ("FZGuLi-S12S"            . 1.2);方正古隶简体
      ("FZGuLi-S12T"            . 1.2);方正古隶繁体
      ("FZBeiWeiKaiShu-S19S"    . 1.2);方正北魏楷书简体
      ("FZBeiWeiKaiShu-Z15T"    . 1.2);方正北魏楷书繁体
      ("FZHei-B01S"             . 1.2);方正黑体简体
      ("FZHei-B01T"             . 1.2);方正黑体繁体
      ("FZHuPo-M04S"            . 1.2);方正琥珀简体
      ("FZHuPo-M04T"            . 1.2);方正琥珀繁体
      ("FZHuaLi-M14S"           . 1.2);方正华隶简体
      ("FZHuaLi-M14T"           . 1.2);方正华隶繁体
      ("FZHuangCao-S09S"        . 1.2);方正黄草简体
      ("FZJianZhi-M23S"         . 1.2);方正剪纸简体
      ("FZJianZhi-M23T"         . 1.2);方正剪纸繁体
      ("FZKaTong-M19S"          . 1.2);方正卡通简体
      ("FZKaTong-M19T"          . 1.2);方正卡通繁体
      ("FZKai-Z03S"             . 1.2);方正楷体简体
      ("FZKai-Z03T"             . 1.2);方正楷体繁体
      ("FZKangTi-S07S"          . 1.2);方正康体简体
      ("FZKangTi-S07T"          . 1.2);方正康体繁体
      ("FZLiBian-S02S"          . 1.2);方正隶变简体
      ("FZLiBian-S02T"          . 1.2);方正隶变繁体
      ("FZLiShu II-S06S"        . 1.2);方正隶二简体
      ("FZLiShu II-S06T"        . 1.2);方正隶二繁体
      ("FZLiShu-S01S"           . 1.2);方正隶书简体
      ("FZLiShu-S01T"           . 1.2);方正隶书繁体
      ("FZMeiHei-M07S"          . 1.2);方正美黑简体
      ("FZNew BaoSong-Z12S"     . 1.2);方正新报宋简体
      ("FZNew ShuSong-Z10T"     . 1.2);方正新书宋繁体
      ("FZNew ShuTi-S08S"       . 1.2);方正新舒体简体
      ("FZNew ShuTi-S08T"       . 1.2);方正新舒体繁体
      ("FZNew XiuLi-Z11T"       . 1.2);方正新秀丽繁体
      ("FZPangTouYu-M24S"       . 1.2);方正胖头鱼简体
      ("FZPangWa-M18S"          . 1.2);方正胖娃简体
      ("FZPangWa-M18T"          . 1.2);方正胖娃繁体
      ("FZPingHe-S11S"          . 1.2);方正平和简体
      ("FZPingHe-S11T"          . 1.2);方正平和繁体
      ("FZPingHei-B04T"         . 1.2);方正平黑繁体
      ("FZQiTi-S14S"            . 1.2);方正启体简体
      ("FZQiTi-S14T"            . 1.2);方正启体繁体
      ("FZShaoEr-M11S"          . 1.2);方正少儿简体
      ("FZShaoEr-M11T"          . 1.2);方正少儿繁体
      ("FZShouJinShu-S10S"      . 1.2);方正瘦金书简体
      ("FZShouJinShu-S10T"      . 1.2);方正瘦金书繁体
      ("FZShuSong-Z01S"         . 1.2);方正书宋简体
      ("FZShuSong-Z01T"         . 1.2);方正书宋繁体
      ("FZShuTi"                . 1.2);方正舒体
      ("FZShuTi-S05S"           . 1.2);方正舒体简体
      ("FZShuTi-S05T"           . 1.2);方正舒体繁体
      ("FZShuiHei-M21S"         . 1.2);方正水黑简体
      ("FZShuiHei-M21T"         . 1.2);方正水黑繁体
      ("FZShuiZhu-M08S"         . 1.2);方正水柱简体
      ("FZShuiZhu-M08T"         . 1.2);方正水柱繁体
      ("FZSong III-Z05S"        . 1.2);方正宋三简体
      ("FZSongHei-B07S"         . 1.2);方正宋黑简体
      ("FZSongHei-B07T"         . 1.2);方正宋黑繁体
      ("FZSongYi-Z13S"          . 1.2);方正宋一简体
      ("FZSongYi-Z13T"          . 1.2);方正宋一繁体
      ("FZTieJinLiShu-S17S"     . 1.2);方正铁筋隶书简体
      ("FZTieJinLiShu-Z14T"     . 1.2);方正铁筋隶书繁体
      ("FZWeiBei-S03S"          . 1.2);方正魏碑简体
      ("FZWeiBei-S03T"          . 1.2);方正魏碑繁体
      ("FZXiDengXian-Z06S"      . 1.2);方正细等线简体
      ("FZXiHei I-Z08S"         . 1.2);方正细黑一简体
      ("FZXiHei I-Z08T"         . 1.2);方正细黑一繁体
      ("FZXiQian-M15S"          . 1.2);方正细倩简体
      ("FZXiQian-M15T"          . 1.2);方正细倩繁体
      ("FZXiShanHu-M13S"        . 1.2);方正细珊瑚简体
      ("FZXiShanHu-M13T"        . 1.2);方正细珊瑚繁体
      ("FZXiYuan-M01S"          . 1.2);方正细圆简体
      ("FZXiYuan-M01T"          . 1.2);方正细圆繁体
      ("FZXiangLi-S17S"         . 1.2);方正祥隶简体
      ("FZXiangLi-S17T"         . 1.2);方正祥隶繁体
      ("FZXiaoBiaoSong-B05S"    . 1.2);方正小标宋简体
      ("FZXiaoBiaoSong-B05T"    . 1.2);方正小标宋繁体
      ("FZXiaoZhuanTi-S13T"     . 1.2);方正小篆体
      ("FZXingKai-S04S"         . 1.2);方正行楷简体
      ("FZXingKai-S04T"         . 1.2);方正行楷繁体
      ("FZYaoTi"                . 1.2);方正姚体
      ("FZYaoTi-M06S"           . 1.2);方正姚体简体
      ("FZYaoTi-M06T"           . 1.2);方正姚体繁体
      ("FZYiHei-M20S"           . 1.2);方正艺黑简体
      ("FZYiHei-M20T"           . 1.2);方正艺黑繁体
      ("FZYingBiKaiShu-S15S"    . 1.2);方正硬笔楷书简体
      ("FZYingBiKaiShu-S15T"    . 1.2);方正硬笔楷书繁体
      ("FZYingBiXingShu-S16S"   . 1.2);方正硬笔行书简体
      ("FZYingBiXingShu-S16T"   . 1.2);方正硬笔行书繁体
      ("FZYouXian-Z09S"         . 1.2);方正幼线简体
      ("FZYouXian-Z09T"         . 1.2);方正幼线繁体
      ("FZZhanBiHei-M22S"       . 1.2);方正毡笔黑简体
      ("FZZhanBiHei-M22T"       . 1.2);方正毡笔黑繁体
      ("FZZhiYi-M12S"           . 1.2);方正稚艺简体
      ("FZZhiYi-M12T"           . 1.2);方正稚艺繁体
      ("FZZhongDengXian-Z07S"   . 1.2);方正中等线简体
      ("FZZhongDengXian-Z07T"   . 1.2);方正中等线繁体
      ("FZZhongKai-B08T"        . 1.2);方正中楷繁体
      ("FZZhongQian-M16S"       . 1.2);方正中倩简体
      ("FZZhongQian-M16T"       . 1.2);方正中倩繁体
      ("FZZhunYuan-M02S"        . 1.2);方正准圆简体
      ("FZZhunYuan-M02T"        . 1.2);方正准圆繁体
      ("FZZongYi-M05S"          . 1.2);方正综艺简体
      ("FZZongYi-M05T"          . 1.2);方正综艺繁体
      ("FangSong"               . 1.2);仿宋
      ("HanaMinA"               . 1.2)
      ("HanaMinB"               . 1.2)
      ("HarmonyOS Sans SC"      . 1.2) ;;鸿蒙黑体
      ("Huiwen-Fangsong"        . 1.2) ;;汇文仿宋
      ("Huiwen-HKHei"           . 1.2) ;;汇文港黑
      ("Huiwen-ZhengKai"        . 1.2) ;;汇文正楷
      ("Huiwen-mincho"          . 1.2) ;;汇文明朝体
      ("Jigmo"                  . 1.2)
      ("Jigmo2"                 . 1.2)
      ("Jigmo3"                 . 1.2)
      ("KaiTi"                  . 1.2);楷体
      ("KaiXinSongA"            . 1.2)
      ("KaiXinSongB"            . 1.2)
      ("Kaiti SC"               . 1.16)
      ("LXGW Neo XiHei Plus"    . 1.2) ;;霞鹜新晰黑＋
      ("LXGW Neo XiHei"         . 1.2) ;;霞鹜新晰黑
      ("LXGW Neo ZhiSong Plus"  . 1.2) ;;霞鹜新致宋＋
      ("LXGW Neo ZhiSong"       . 1.2) ;;霞鹜新致宋
      ("LXGW WenKai Mono GB"    . 1.2)
      ("霞鹜文楷等宽 GB"        . 1.2)
      ("LXGW WenKai Mono Light" . 1.2)
      ("LXGW WenKai Mono"       . 1.2);霞鹜文楷等宽
      ("LXGW ZhenKai GB"        . 1.2) ;;霞鹜臻楷 GB
      ("LXGW ZhenKai Slab GB"   . 1.2) ;;霞鹜臻楷 Slab GB
      ("Lantinghei SC"          . 1.16)
      ("LiSu"                   . 1.2);隶书
      ("MS Gothic"              . 1.2)
      ("Microsoft YaHei"        . 1.2);微软雅黑
      ("NSimSun"                . 1.2);新宋体
      ("Noto Color Emoji"       . 0.95) ;; 0.91
      ("Noto Sans Mono CJK SC"  . 1.2)
      ("Noto Serif SC Light"    . 1.2)
      ("Old Newspapers Sung"    . 1.2) ;;民国报纸字体
      ("PingFang SC"            . 1.16)
      ("QIJIC"                  . 1.2)
      ("STCaiyun"               . 1.2);华文彩云
      ("STFangsong"             . 1.2);华文仿宋
      ("STHupo"                 . 1.2);华文琥珀
      ("STKaiti"                . 1.2);华文楷体
      ("STLiti"                 . 1.2);华文隶书
      ("STSong"                 . 1.2);华文宋体
      ("STXihei"                . 1.2);华文细黑
      ("STXingkai"              . 1.2);华文行楷
      ("STXinwei"               . 1.2);华文新魏
      ("STZhongsong"            . 1.2);华文中宋
      ("Sarasa Term SC Nerd"    . 1.2);终端更纱黑体-简 Nerd
      ("Segoe UI Symbol"        . 1.0)
      ("SimHei"                 . 1.2);黑体
      ("SimSun"                 . 1.2);宋体
      ("SimSun-ExtB"            . 1.2)
      ("Songti SC"              . 1.2)
      ("Symbola"                . 1.3)
      ("TW-MOE-Std-Kai"         . 1.2)
      ("TsukuMin Pro"           . 1.2);筑紫明朝体
      ("Unifont"                . 1.2)
      ("WenQuanYi Micro Hei"    . 1.2)
      ("WenQuanYi Zen Hei Mono" . 1.2)
      ("WenQuanYi Zen Hei"      . 1.2)
      ("YouYuan"                . 1.2);幼圆
      ("Yuanti SC"              . 1.16)
      ("文鼎ＰＬ简中楷"         . 1.2) ;;朱雀仿宋（预览测试版）
      ("寒蝉端黑宋Pro"          . 1.2)
      ("FlyFlowerSong"          . 1.2)
      ("鼎猎宋刻体"             . 1.2)
      ("方正仿宋简体"           . 1.2)
      ("方正黑体简体"           . 1.2)
      ("方正清刻本悦宋简体"     . 1.2)
      ("方正新书宋_GB18030"     . 1.2)
      ("霞鹜文楷等宽"           . 1.2)
      ("霞鹜文楷 GB"            . 1.2)
      ("方正楷体简体"           . 1.2)
      ("方正魏碑简体"           . 1.2)
      ("民国报纸字体"           . 1.2)
      ("汇文港黑"               . 1.2)
      ("汇文明朝体"             . 1.2)
      ("汇文正楷"               . 1.2)
      ("汇文仿宋"               . 1.2)
      ("思源等宽 N"             . 1.2)
      ("霞鹜臻楷 Slab GB"       . 1.2)
      ("仓耳今楷03-6763 W03"    . 1.2)
      ("仓耳今楷04 W03"         . 1.2)
      ("仓耳今楷05 W04"         . 1.2)
      ("仓耳今楷01 W03"         . 1.2)
      ("仓耳今楷01 W02"         . 1.2)
      ("仓耳今楷02 W03"         . 1.2)
      ("仓耳今楷02 W02"         . 1.2)
      ("仓耳今楷03 W02"         . 1.2)
      ("仓耳今楷03 W03"         . 1.2)
      ("仓耳今楷04 W02"         . 1.2)
      ("仓耳今楷04 W04"         . 1.2)
      ("仓耳玄三02 W02"         . 1.2)
      ("仓耳玄三02 W03"         . 1.2)
      ("仓耳玄三03 W02"         . 1.2)
      ("仓耳玄三03 W03"         . 1.2)
      ("仓耳玄三01 W02"         . 1.2)
      ("霞鹜臻楷 GB"            . 1.2)
      ("朱雀仿宋（预览测试版）" . 1.2)
      ("思源黑体"               . 1.2)
      ("思源宋体"               . 1.2)
      ("仿宋"                   . 1.2)
      ("华文中宋"               . 1.2)
      ("华文仿宋"               . 1.2)
      ("华文宋体"               . 1.2)
      ("华文彩云"               . 1.2)
      ("华文新魏"               . 1.2)
      ("华文楷体"               . 1.2)
      ("华文琥珀"               . 1.2)
      ("华文细黑"               . 1.2)
      ("华文行楷"               . 1.2)
      ("华文隶书"               . 1.2)
      ("宋体"                   . 1.2)
      ("幼圆"                   . 1.2)
      ("微软雅黑"               . 1.2)
      ("新宋体"                 . 1.2)
      ("方正姚体"               . 1.2)
      ("方正舒体"               . 1.2)
      ("楷体"                   . 1.2)
      ("等线"                   . 1.2)
      ("隶书"                   . 1.2)
      ("霞鹜新晰黑"             . 1.2)
      ("霞鹜新晰黑＋"           . 1.2)
      ("霞鹜新致宋"             . 1.2)
      ("霞鹜新致宋＋"           . 1.2)
      ("鸿蒙黑体"               . 1.2)
      ("黑体"                   . 1.2)
      ))

(defcustom font-ease-charsets-default-font
    '(((kana han symbol cjk-misc bopomofo) . "霞鹜文楷等宽")
      ((emoji) .  "Twitter Color Emoji"))
    "Default fonts for specific character sets."
    :type '(alist :key-type (list symbol) :value-type string)
    :group 'font-ease)

(defcustom font-ease-charsets-fallback-fonts
    '(((kana han symbol cjk-misc bopomofo) .
       ("霞鹜文楷等宽"
        "Microsoft YaHei"
        "HanaMinB"
        "Noto Sans Mono CJK SC"
        "Jigmo"
        "Jigmo2"
        "Jigmo3"
        "LXGW WenKai Mono Light"
        "Microsoft Yahei"
        "LXGW WenKai"
        "Sarasa Term SC Nerd"
        "HarmonyOS Sans SC"
        "PingFang SC"
        "STFangsong"
        "TW-MOE-Std-Kai"
        "SimSun"
        "WenQuanYi Micro Hei"
        "WenQuanYi Zen Hei Mono"
        "Unifont"
        "京華老宋体"))
      ((unicode symbol emoji) .
       ("Twitter Color Emoji"
        "Segoe UI Emoji"
        "all-the-icons"
        "file-icons"
        "Material Icons"
        "github-octicons"
        "FontAwesome"
        "Weather Icons"
        "EmojiOne Color"
        "Symbols Nerd Font Mono"
        "Noto Color Emoji"
        "Symbola"
        "Segoe Ul Symbol"
        "HanaMinB"
        "Jigmo"
        "Jigmo2"
        "Jigmo3"
        "Noto Sans Mono CJK SC"
        "SimSun"
        "Quivira"
        "Unifont")))
    "Fallback fonts for specific character sets."
    :type '(alist :key-type (list symbol) :value-type (repeat string))
    :group 'font-ease)


(setq font-ease-font-size font-ease-default-size)

;; Enable font customization for charset 'symbols, which contains puncuation
;; marks, emoji, etc.
(setq use-default-font-for-symbols nil)

(defun font-ease-font-settings ()
    "Apply font configuration for the current frame.
This function sets up default fonts, variable pitch fonts, and character set
fonts based on the customization variables."
    (interactive)
    ;; 根据默认的英文字体的大小，重新计算缩放比例
    (setq face-font-rescale-alist
          (mapcar (lambda (pair)
                      (let* (
                             (key (car pair))
                             (current-value (cdr pair))
                             (new-value (*   font-ease-default-scale (/ current-value 1.2))))
                          (cons key new-value)))
                  font-ease-face-font-rescale-alist))

    (when (boundp 'my-font-ease-face-font-rescale-alist)
        (setq face-font-rescale-alist
              (append  face-font-rescale-alist (mapcar (lambda (pair)
                                                           (let* (
                                                                  (key (car pair))
                                                                  (current-value (cdr pair))
                                                                  (new-value (*   font-ease-default-scale (/ current-value 1.2))))
                                                               (cons key new-value)))
                                                       my-font-ease-face-font-rescale-alist))))

    ;;设置默认以及等宽字体
    (when (font-ease-font-installed-p (symbol-name (font-get font-ease-default-font :family)))
        (font-put font-ease-default-font :size font-ease-font-size)
        ;;  (set-frame-font font-ease-default-font nil t) ;;不能设置这个，vertico frame 等出来的中文字体会很奇怪
        (dolist (face '(default fixed-pitch))
            (set-face-attribute face nil :font font-ease-default-font)))

    ;;设置可变字体
    (if (and font-ease-enable-variable-font (font-ease-font-installed-p (symbol-name (font-get font-ease-variable-font :family))))
            (dolist (face '(variable-pitch))
                (font-put font-ease-variable-font :size font-ease-font-size)
                (set-face-attribute face nil :font font-ease-variable-font))
	    (when (font-ease-font-installed-p (symbol-name (font-get font-ease-default-font :family)))
            (dolist (face '(variable-pitch))
                (set-face-attribute face nil :font font-ease-default-font))))

    ;;设置各种字符集的默认字体
    (dolist (charsets-font font-ease-charsets-default-font)
        (let* ((charsets (car charsets-font))
               (font-name (cdr charsets-font)))
            (when (font-ease-font-installed-p font-name)
                (message "Font %s exists" font-name)
                (dolist (charset charsets)
                    (set-fontset-font (frame-parameter nil 'font)  charset (font-spec :family font-name))))))

    ;;设置各字符集的回调字体
    (dolist (charset-fonts font-ease-charsets-fallback-fonts)
        (let* ((charsets (car charset-fonts))
               (font-names (cdr charset-fonts)))
            (dolist (font-name font-names)
                (when (font-ease-font-installed-p font-name)
                    (dolist (charset charsets)
                        (set-fontset-font (frame-parameter nil 'font) charset (font-spec :family font-name
                                                                                         ) nil 'append))))))

    (when (eq system-type 'windows-nt)
        (set-fontset-font t '(#x1F300 . #x1F5FF) "Segoe UI Symbol" nil 'append))

    ;;重置 lsp bridge 补全窗口字体
    (if (boundp 'acm-mode)
            (if acm-menu-frame
                    (acm-frame-delete-frame acm-menu-frame)
                (acm-frame-restore-font)))

    ;;重置 corfu 补全窗口字体
    (when (boundp 'corfu-mode)
        (coru--refresh-frame))

    ;;重置 company-mode 补全窗口字体
    (when (boundp 'company-mode)
        (company-refresh-fonts))

    ;; ;;重置 which-key-posframe 字体
    ;; (when (boundp 'which-key-posframe-mode)
    ;;   (which-key-posframe--refresh-frame))
    )

;;;###autoload
(cl-defun font-ease-increase-font-size ()
    "Increase the font size by `font-ease-font-step'."
    (interactive)
    (setq font-ease-font-size (+ font-ease-font-size font-ease-font-step))
    (font-ease-font-settings))

;;;###autoload
(cl-defun font-ease-decrease-font-size ()
    "Decrease the font size by `font-ease-font-step'."
    (interactive)
    (setq font-ease-font-size (- font-ease-font-size font-ease-font-step))
    (font-ease-font-settings))

(when font-ease-use-default-keybindings
    (define-key global-map (kbd "C-x C--")        #'font-ease-decrease-font-size)
    (define-key global-map (kbd "C-x C-=")        #'font-ease-increase-font-size)
    (define-key global-map (kbd "<C-wheel-up>")   #'font-ease-increase-font-size)
    (define-key global-map (kbd "<C-wheel-down>") #'font-ease-decrease-font-size))

;; 设置 org mode 相关的样式
(with-eval-after-load 'org
    (custom-theme-set-faces
     'user
     ;; '(org-default                 ((t (:inherit variable-pitch))))
     '(org-block                 ((t (:inherit fixed-pitch))))
     '(org-block-begin-line      ((t (:inherit fixed-pitch))))
     '(org-block-end-line        ((t (:inherit org-block-begin-line ))))
     '(org-checkbox              ((t (:inherit fixed-pitch))))
     '(org-cite                  ((t (:inherit fixed-pitch))))
     '(org-code                  ((t (:inherit (shadow fixed-pitch)))))
     '(org-date                  ((t (:inherit (shadow fixed-pitch)))))
     '(org-document-info         ((t (:inherit (shadow fixed-pitch) :foreground "dark orange"))))
     '(org-document-info-keyword ((t (:inherit (shadow fixed-pitch)))))
     '(org-drawer                ((t (:inherit (shadow fixed-pitch)))))
     '(org-ellipsis              ((t (:inherit fixed-pitch :foreground "gray40" :underline nil))))
     '(org-formula               ((t (:inherit fixed-pitch))))
     '(org-hide                  ((t (:inherit fixed-pitch))))
     '(org-indent                ((t (:inherit (org-hide fixed-pitch)))))
     '(org-list-dt               ((t (:inherit fixed-pitch))))
     '(org-meta-line             ((t (:inherit (font-lock-comment-face fixed-pitch)))))
     '(org-properties            ((t (:inherit fixed-pitch))))
     '(org-property-value        ((t (:inherit fixed-pitch))) t)
     '(org-quote                 ((t (:inherit fixed-pitch))))
     '(org-special-keyword       ((t (:inherit (font-lock-comment-face fixed-pitch)))))
     '(org-src                   ((t (:inherit fixed-pitch))))
     '(org-table                 ((t (:inherit fixed-pitch))))
     '(org-tag                   ((t (:inherit (shadow fixed-pitch) :weight bold :height 0.8))))
     '(org-todo                  ((t (:inherit fixed-pitch))))
     '(org-verbatim              ((t (:inherit (shadow fixed-pitch)))))
     '(org-link                  ((t (:inherit fixed-pitch  :underline t :foreground "royal blue"))))))

(if (display-graphic-p)
        (progn
            (font-ease-font-settings))
    (progn
        (add-hook 'after-make-frame-functions #'font-ease-font-settings 100)
        (message "new frame font settings")))

;; server模式下需要启用以下hook
;;(add-hook 'server-after-make-frame-hook #'font-ease-font-settings)

;; For emacsclient.
;; (add-hook 'before-make-frame-hook #'font-ease-font-settings 100)

(provide 'fontease)
;;; fontease.el ends here
