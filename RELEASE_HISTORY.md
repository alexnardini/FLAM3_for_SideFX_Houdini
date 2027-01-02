# FLAM3H™

</br>

<p align="center">
  <img width="160" height="160" src="./img/LOGO_F_github.svg" />
</p>

</br>

## Web

**[FLAM3H™ website](https://www.alexnardini.net)**</br>
**[FLAM3H™ youtube](https://www.youtube.com/@alexnardiniITALY/videos)**</br>
**[FLAM3H™ instagram](https://www.instagram.com/alexnardini/)**

## License
- Software: [GNU GPL v3.0](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini?tab=GPL-3.0-1-ov-file)
- Software: [GNU GPL v3.0 Addon](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini?tab=License-2-ov-file)
- Documentation: [CC BY-SA 4.0](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini?tab=License-3-ov-file)
- [Third-Party Notices](./THIRD-PARTY_NOTICES.md)

## Platforms
_One code base, multiple platforms._
- **Win**, **Mac**, **Linux**

## Houdini versions
_The following are Houdini versions where FLAM3H™ is fully functional, tested and supported._
- **H22.0 CL***
- **H21.0 CL**
- **H20.5 CL**
- **H19.0** to **H20.0** ( _no longer maintained_ )

_(*)_ _Indicate the version allowed to run on future Houdini releases._

</br>
</br>

## Release history
Below is a list of all the **FLAM3H™** (_and_ **FLAM3H™USD**) releases and the updates that went into each.</br>
They are all available in this Github repository.

</br>

<details>
<summary>
<img src="./icons/iconSVGR.svg" width="64" height="40" style="vertical-align: middle;">
<h1 style="display: inline;">2027 Releases</h1>
</summary>

<br>
<br>

## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.3.14 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.3.14)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.3.14 indie -> H22.0 UP</br>FLAM3H™ v2.2.60 indie -> H21.0</br>FLAM3H™ v2.2.26 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ( _no longer maintained_ ) #### 

- **Small fixes/improvements as part of an ongoing polishing pass**:
   - _Worth a mention_:
      - OpenCL compiler options were not properly wired to their UI toggles parameters so they were always ON.
      - Fixed Bwraps variation as it was using a sqrt() instead of sqr ( _**GPU** and **CPU**_ ).
      - Fixed Polynomial variation as it was multiplying by its weight twice in some of its calculations ( _**GPU**_ ).


<br>
<br>







</details>

<details>
<summary>
<img src="./icons/iconSVGR.svg" width="64" height="40" style="vertical-align: middle;">
<h1 style="display: inline;">2026 Releases</h1>
</summary>

<br>
<br>

## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.3.12 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.3.12)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.3.12 indie -> H22.0 UP</br>FLAM3H™ v2.2.58 indie -> H21.0</br>FLAM3H™ v2.2.24 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ( _no longer maintained_ ) #### 

- **Small fixes/improvements as part of an ongoing polishing pass**:
   - _Worth a mention_:
      - Fixed Lazysusan variation as it was not matching the output of the original Flam3 ( _**GPU** and **CPU**_ ).
      - Fixed Elliptic variation with negative weight values ( _**GPU**_ ).
      - H22 reset parameter's kwargs definitions now reset also the parameters slider ranges.


<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.3.10 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.3.10)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.3.10 indie -> H22.0 UP</br>FLAM3H™ v2.2.56 indie -> H21.0</br>FLAM3H™ v2.2.22 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ( _no longer maintained_ ) #### 

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New**: Added atomic file writing to prevent partial writes by writing to a temporary file and atomically replacing the destination ( _palette( **JSON** ) and flame( **XML** ) presets_ ). This prevents invalid or partially written JSON/XML from overwriting the existing file.
- **Small fixes/improvements as part of an ongoing polishing pass**
- **FLAM3H™ for H19 to H20 is no longer maintained.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.3.05 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.3.05)  ##

#### FLAM3H™ v2.3.05 indie -> H22.0 UP</br>FLAM3H™ v2.2.51 indie -> H21.0</br>FLAM3H™ v2.2.17 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New**: Added a shared XML parser factory with explicit security policy when loading XML files.
- **Fix**: Better handling for when we are loading a flame preset with no palette data ( _F3H module py3.7 was already handling it correctly so I lost along the way ;)_ )
- **Fix**: Guarded a possible ZeroDivisionError when only one color is present in the loaded JSON palette preset.
- **Fix**: fixed a check inside in_util_make_PRE and in_util_make_POST.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.3.01 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.3.01)  ##

#### FLAM3H™ v2.3.01 indie -> H22.0 UP</br>FLAM3H™ v2.2.47 indie -> H21.0</br>FLAM3H™ v2.2.13 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **Fix**: Java-based editors store almost every numeric field internally as a double (floating point) and serialize them out as "100.0" or "1.0" when saving XML. By contrast, FLAM3H™ Python parsers strictly map **quality** and others to integer types ( **`int()`** ), which caused FLAM3H™ Python parsers to crash ( **`value error`**) on the decimal point. It is now fixed.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.3.00 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.3.00)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.3.00 indie -> H22.0 UP</br>FLAM3H™ v2.2.46 indie -> H21.0</br>FLAM3H™ v2.2.12 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New**: OpenCL kernel specialization now run within its own compiled cvex nodes.
- **OpenCL code updates**: Specialized OpenCL **F3C** variations: 
   - **Cos**
   - **Cosh**
   - **Cot**
   - **Coth**
   - **Csc**
   - **Csch**
   - **Sec**
   - **Sech**
   - **Sin**
   - **Sinh**
   - **Tan**
   - **Tanh**
   - **Cross**
   - **Curve**
   - **Edisc**
   - **Escher**
   - **Fan2**

- **Fix**: Upgraded **vcc** compiler to version: **22.0.521**
- **Small fixes/improvements as part of an ongoing polishing pass**
- **Updated HDA documentation**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.2.95 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.2.95)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.2.95 indie -> H22.0 UP</br>FLAM3H™ v2.2.41 indie -> H21.0</br>FLAM3H™ v2.2.07 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **Fix**: When saving out flame presets containing FF/iterators with all their **VAR** weights set to **0**(_Zero_) they were not properly loaded back. It is now fixed.
- **OpenCL code updates**: Improved pre-processor conditional logic ( _specialized OpenCL kernels_ ).



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.2.92 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.2.92)  ##

#### FLAM3H™ v2.2.92 indie -> H22.0 UP</br>FLAM3H™ v2.2.38 indie -> H21.0</br>FLAM3H™ v2.2.04 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **OpenCL code updates**: More conservative use of the GPU local memory when using specialized kernels.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.2.88 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.2.88)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.2.88 indie -> H22.0 UP</br>FLAM3H™ v2.2.34 indie -> H21.0</br>FLAM3H™ v2.2.00 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **OpenCL code updates H20.5, H21, H22 UP**: Improved OpenCL kernels specialization:

   - Some Flames have shown significant performance improvements, while others have shown little to no improvement at all.
   
   - On average, it delivers a 15–20% performance improvement over the previously released specialized OpenCL kernels in simple to moderately complex Flame setups. However, it really starts to shine as setups become increasingly complex, with many iterators and multiple variations per iterator, delivering performance gains of 2x to 4x over general-purpose kernels.
   
- **Small fixes/improvements as part of an ongoing polishing pass**
- **Updated HDA documentation**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.2.64 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.2.64)  ##

#### FLAM3H™ v2.2.64 indie -> H22.0 UP</br>FLAM3H™ v2.2.10 indie -> H21.0</br>FLAM3H™ v2.1.76 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New H20.5, H21, H22 UP**: Introducing OpenCL Kernels Specialization:

   - By defaults, FLAM3H™ GPU mode uses general-purpose OpenCL kernels.<br/><br/>When this toggle is turned On/Active, the OpenCL kernels are specialized for the current Flame setup, stripping away almost all unnecessary code and retaining only the functionality and execution paths required by the current configuration.<br/><br/>This is the first step toward complete kernel specialization. More granular and aggressive specialization options will eventually be introduced in the future.<br/><br/>Read the FLAM3H™ HDA documentation to know more about it.

<br/>

- **Fix H20.5, H21, H22 UP**: OpenCL Kernel Options are now properly built and chained to always use only a single space between them.
- **Small fixes/improvements as part of an ongoing polishing pass**
- **Updated HDA documentation**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.64 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.64)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.1.64 indie -> H22.0 UP</br>FLAM3H™ v2.1.10 indie -> H21.0</br>FLAM3H™ v2.0.76 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **Small fixes/improvements as part of an ongoing polishing pass**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.62 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.62)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.1.62 indie -> H22.0 UP</br>FLAM3H™ v2.1.08 indie -> H21.0</br>FLAM3H™ v2.0.74 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **Fix**: Updated all metadata.
- **Fix**: FLAM3H™ for H20.5 inherited most of the new icons.
- **Updated GIT documentation**

#### FLAM3H™USD v0.3.00 indie -> H22.0 UP</br>FLAM3H™USD v0.2.80 indie -> H21.0</br>FLAM3H™USD v0.2.75 indie -> H20.5</br>FLAM3H™USD v0.2.52 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **Fix**: Updated all metadata.
- **Fix**: FLAM3H™USD for H20.5 inherited most of the new icons.

#### PALETTE Recipes HDAs v1.0.26 indie -> H21.0, H22.0 UP</br>

- **Fix**: Updated all metadata.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.58 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.58)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.1.58 indie -> H22.0 UP</br>FLAM3H™ v2.1.04 indie -> H21.0</br>FLAM3H™ v2.0.66 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New H22 ONLY**: Many improvements on most of the HDA asset UI icons.

   - _While all the UI icon sets have been tested with both dark and light Houdini color themes, they are best suited to light color themes, my favorite being the H22.0 experimental light color theme: **Polar Bear**_.
   - _FLAM3H™ for H21.0 inherited most of these new icons_.

- **Fix H22 ONLY**: FLAM3H™ for H22.0 NEW UI had its xform handle viz for the FF ( _finalXForm_ ) broken. It is now fixed ( _a regression from a preview release_ ).
- **Fix H21 and H22 ONLY**: Improved svg icons metadata.
- **Updated HDA documentation**
- **Updated GIT documentation**

#### FLAM3H™USD v0.2.97 indie -> H22.0 UP</br>FLAM3H™USD v0.2.77 indie -> H21.0</br>FLAM3H™USD v0.2.69 indie -> H20.5</br>FLAM3H™USD v0.2.52 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **New H22 ONLY**: Improvements on some of the HDA asset UI icons.

   - _While all the UI icon sets have been tested with both dark and light Houdini color themes, they are best suited to light color themes, my favorite being the H22.0 experimental light color theme: **Polar Bear**_.
   - _FLAM3H™USD for H21.0 inherited most of these new icons_.

- **Fix H21 and H22 ONLY**: Improved svg icons metadata.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.46 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.46)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.1.46 indie -> H22.0 UP</br>FLAM3H™ v2.0.97 indie -> H21.0</br>FLAM3H™ v2.0.66 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New H22 ONLY**: Updated and improved most of the HDAs assets icons and documentation's icons. This include an improved design for all the UI swirly star and palette icons.
- **Updated HDA documentation H22 ONLY**
- **Updated GIT documentation**

#### FLAM3H™USD v0.2.93 indie -> H22.0 UP</br>FLAM3H™USD v0.2.73 indie -> H21.0</br>FLAM3H™USD v0.2.69 indie -> H20.5</br>FLAM3H™USD v0.2.52 indie -> H19.0 to H20 ####

- **New H22 ONLY**: Updated and improved most of the HDAs assets icons and documentation's icons. This include an improved design for all the UI swirly star icons.

#### PALETTE Recipes HDAs v1.0.22 indie -> H21.0, H22.0 UP</br>

- **New H21 and H22 ONLY**: Updated and improved most of the HDAs assets icons and documentation's icons.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.38 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.38)  ##

#### FLAM3H™ v2.1.38 indie -> H22.0 UP</br>FLAM3H™ v2.0.97 indie -> H21.0</br>FLAM3H™ v2.0.66 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **Fix H22 NEW UI ONLY**: Improved few more parameters tooltips here and there.
- **New H22 ONLY**: A new intro/about banner image has been added when H22 is running using the new ui (_keeping the preview intro/banner image when H22 is running using the old ui_).
- **New H22 ONLY**: The about box is now showing the Houdini's `hou.thirdPartyLibraryVersions()['python']['version']`.
- **fix H22 ONLY**: Updated some HDA icons.
- **Fix**: When copying and pasting FLAM3H™ between different Houdini sessions and versions, the about box infos was not updating. It is now fixed. 

#### FLAM3H™USD v0.2.90 indie -> H22.0 UP</br>FLAM3H™USD v0.2.73 indie -> H21.0</br>FLAM3H™USD v0.2.69 indie -> H20.5</br>FLAM3H™USD v0.2.52 indie -> H19.0 to H20 ####

- **New H22 ONLY**: A new intro/about banner image has been added when H22 is running using the new ui (_keeping the preview intro/banner image when H22 is running using the old ui_).
- **New H22 ONLY**: The about box is now showing the Houdini's `hou.thirdPartyLibraryVersions()['python']['version']`.
- **fix H22 ONLY**: Updated some HDA icons.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.33 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.33)  ##

#### FLAM3H™ v2.1.33 indie -> H22.0 UP</br>FLAM3H™ v2.0.97 indie -> H21.0</br>FLAM3H™ v2.0.66 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New H22 ONLY**: FLAM3H™ now run also on H22 Python 3.11 distribution.
- **Fix H22 NEW UI ONLY**: Improved parameters tooltips (_including some internal nodes UI parameter tooltips_).
- **Fix**: FLAM3H™ TAG info visualizer was still displaying the CPU iterations number when in GPU mode. It is now fixed.

#### FLAM3H™USD v0.2.86 indie -> H22.0 UP</br>FLAM3H™USD v0.2.73 indie -> H21.0</br>FLAM3H™USD v0.2.69 indie -> H20.5</br>FLAM3H™USD v0.2.52 indie -> H19.0 to H20 ####

- **New H22 ONLY**: FLAM3H™USD now run also on H22 Python 3.11 distribution.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.30 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.30)  ##

#### FLAM3H™ v2.1.30 indie -> H22.0 UP</br>FLAM3H™ v2.0.96 indie -> H21.0</br>FLAM3H™ v2.0.65 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **Fix H22 NEW UI ONLY**: Improved parameters tooltips ( _more icons from the Houdini's **`hicon:/..`** catalog being used and better formatting where needed_ ).
- **New H22 NEW UI ONLY**: Internal File nodes now offer the same UI interface and functionalities as the one provided already by the internal compiled Cvex and OpenCL C nodes.
- **Updated GIT documentation**: Fixed some images filenames and brought back some infos previously removed.

#### FLAM3H™USD v0.2.85 indie -> H22.0 UP</br>FLAM3H™USD v0.2.73 indie -> H21.0</br>FLAM3H™USD v0.2.69 indie -> H20.5</br>FLAM3H™USD v0.2.52 indie -> H19.0 to H20 ####

- **Fix H22 NEW UI ONLY**: Improved parameters tooltips.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.25 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.25)  ##

#### FLAM3H™ v2.1.25 indie -> H22.0 UP</br>FLAM3H™ v2.0.96 indie -> H21.0</br>FLAM3H™ v2.0.65 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **Fix**: A rare bug sometime prevented FLAM3H™ to update its **`last_loaded_xml`** data when rendering with Karma interactively in the viewport while loading different flame files. It has now been guarded against, even though it rarely happened.
- **Updated GIT documentation**: Added HDA bgeo geometry files preview images.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.24 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.24)  ##

#### FLAM3H™ v2.1.24 indie -> H22.0 UP</br>FLAM3H™ v2.0.95 indie -> H21.0</br>FLAM3H™ v2.0.64 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New H22 NEW UI ONLY**: All parametric variations parameter tooltips have been revamped with more informative icons.
- **Updated HDA documentation**

#### FLAM3H™USD v0.2.82 indie -> H22.0 UP</br>FLAM3H™USD v0.2.73 indie -> H21.0</br>FLAM3H™USD v0.2.69 indie -> H20.5</br>FLAM3H™USD v0.2.52 indie -> H19.0 to H20 ####

- **New**: Operator path parameter now properly filter FLAM3H™ asset node type.


<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.22 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.22)  ##

#### FLAM3H™ v2.1.22 indie -> H22.0 UP</br>FLAM3H™ v2.0.95 indie -> H21.0</br>FLAM3H™ v2.0.64 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New H22 NEW UI ONLY**: All parameter tooltips have been revamped with more informative icons and improved formatting.

#### FLAM3H™USD v0.2.81 indie -> H22.0 UP</br>FLAM3H™USD v0.2.72 indie -> H21.0</br>FLAM3H™USD v0.2.68 indie -> H20.5</br>FLAM3H™USD v0.2.51 indie -> H19.0 to H20 ####

- **New H22 NEW UI ONLY**: All parameter tooltips have been revamped with more informative icons and improved formatting.


<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.19 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.19)  ##

#### FLAM3H™ v2.1.19 indie -> H22.0 UP</br>FLAM3H™ v2.0.95 indie -> H21.0</br>FLAM3H™ v2.0.64 indie -> H20.5</br>FLAM3H™ v1.9.89 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New**: All the FLAM3H™ node’s user and cached data has been renamed. The names are now prefixed with "**f3h::**", and some data items have slightly different names. Sorry for the inconvenience, but this change will make things better moving forward.
- **Fix**: OpenCL Popcorn variation was behaving incorrectly with negative weight values. It is now fixed.
- **Small fixes/improvements as part of an ongoing polishing pass**
- **Updated HDA documentation**


<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.15 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.15)  ##

#### FLAM3H™ v2.1.15 indie -> H22.0 UP</br>FLAM3H™ v2.0.91 indie -> H21.0</br>FLAM3H™ v2.0.62 indie -> H20.5</br>FLAM3H™ v1.9.88 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New H22 ONLY**: Added a version of the HDA that uses the old Houdini 22.0 UI skin instead.

   - _Note that the UI layout, tooltips, and other visual features differ,</br>so only use this HDA file if you intend to use Houdini 22 in Old UI mode_.

- **Updated HDA documentation H21, H22 ONLY**:
   
   - Added palette presets SVG banner image.
   - Added informations on how to display a palette Recipe HDA definition Help Card.

<br>
<br>

#### FLAM3H™USD v0.2.78 indie -> H22.0 UP</br>FLAM3H™USD v0.2.72 indie -> H21.0</br>FLAM3H™USD v0.2.68 indie -> H20.5</br>FLAM3H™USD v0.2.51 indie -> H19.0 to H20 ####

- **New H22 ONLY**: Added a version of the HDA that uses the old Houdini 22.0 UI skin instead.

   - _Note that the UI layout, tooltips, and other visual features differ,</br>so only use this HDA file if you intend to use Houdini 22 in Old UI mode_.

<br>
<br>

#### PALETTE Recipes HDAs v1.0.18 indie -> H21.0, H22.0 UP</br>

- **Fix H21, H22 ONLY**: Some Recipes menu had their group header with only a colon and no label (_both FLAM3H™ and Apophysis Recipe HDAs_). It is now fixed.


<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.12 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.12)  ##

#### FLAM3H™ v2.1.12 indie -> H22.0 UP</br>FLAM3H™ v2.0.90 indie -> H21.0</br>FLAM3H™ v2.0.62 indie -> H20.5</br>FLAM3H™ v1.9.88 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

_This update require a restart of Houdini to fully pickup the changes_.

- **OpenCL code updates**: OpenCL RNG now initialize consecutive 32-bit RNG states (non-overlapping).
- **Python code improvements**: Updated hou.session attributes names to all start with "F3H_*" for FLAM3H™.
- **Updated GIT documentation**

<br>
<br>

#### FLAM3H™USD v0.2.76 indie -> H22.0 UP</br>FLAM3H™USD v0.2.72 indie -> H21.0</br>FLAM3H™USD v0.2.68 indie -> H20.5</br>FLAM3H™USD v0.2.51 indie -> H19.0 to H20 ####

- **Python code improvements**: Updated hou.session attributes names to all start with "F3HUSD_*" for FLAM3H™USD.

<br>
<br>

#### PALETTE Recipes HDAs v1.0.16 indie -> H21.0, H22.0 UP</br>

- **Fix**: Removed a duplicate preset data from the Apophysis palette library.
- **Updated GIT documentation**: [**Palette presets previews**](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/__FLAM3H_palette_libs/README.md#palette-previews) now include a permalink to their **f3h_hex** json data.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.10 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.10)  ##

#### FLAM3H™ v2.1.10 indie -> H22.0 UP</br>FLAM3H™ v2.0.88 indie -> H21.0</br>FLAM3H™ v2.0.60 indie -> H20.5</br>FLAM3H™ v1.9.88 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New**: Extra Files Option `/Source` data now all point to the local github repository location. This allow to easily reload and update all the extra files in one click (_Reload All Files_). Such a quality of life improvements considering how many files especially icons and source files are being uploaded into the HDA extra files section.
- **New**: HDA documentation SVG illustrations are now part of this repository.
- **Updated GIT documentation**

<br>
<br>

#### FLAM3H™USD v0.2.75 indie -> H22.0 UP</br>FLAM3H™USD v0.2.71 indie -> H21.0</br>FLAM3H™USD v0.2.67 indie -> H20.5</br>FLAM3H™USD v0.2.51 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

- **New**: Extra Files Option `/Source` data now all point to the local github repository location. This allow to easily reload and update all the extra files in one click (_Reload All Files_). Such a quality of life improvements considering how many files especially icons and source files are being uploaded into the HDA extra files section.

<br>
<br>

#### PALETTE Recipes HDAs v1.0.15 indie -> H21.0, H22.0 UP</br>

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

- **New**: Extra Files Option `/Source` data now all point to the local github repository location. This allow to easily reload and update all the extra files in one click (_Reload All Files_). Such a quality of life improvements considering how many files especially icons and source files are being uploaded into the HDA extra files section.
- **New**: Palette icon preview SVG file rectangle now has rounded corners
- **New**: Palette icon preview SVG file rectangle now has its Recipe HDA definition icon/logo overimposed in the bottom-left corner.
- **New**: Palette icon preview SVG file rectangle now uses a true gradient to represent the palette colors instead of a sequence of boxes for an higher quality representation (_and smaller file size overall_).
- **Fix**: Some of the Recipes HDA definitions did not have the palette icon preview SVG file properly uploaded into their extra files sections. It is now fixed.
- **Fix**: Fixed Copyright notice to use the year it has been first released to the public (_2026_).
- **Updated GIT documentation**: [**Palette presets previews**](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/__FLAM3H_palette_libs/README.md#palette-previews)

- **Note**: You can preview their new help card with the following template python code:
   ```python
   # The name of the Recipe HDA definition for which you want to display the Help.
   #
   # The following definition lives inside: alexnardini__FLAM3H_f3h_palette.hda
   # so you need that HDA installed into your Houdini's otls directory
   definition_name: str = "alexnardini::Data/f3h_archviz_hq_set_a_01"

   # Get its node type
   definition_node_type: hou.OpNodeType = hou.nodeType(definition_name)

   # Display its Documentation
   hou.ui.displayNodeHelp(definition_node_type)

   # You can also print its internal version number
   print(definition_node_type.definition().version())
   ```



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.02 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/2.1.02)  ##

#### FLAM3H™ v2.1.02 indie -> H22.0 UP</br>FLAM3H™ v2.0.82 indie -> H21.0</br>FLAM3H™ v2.0.55 indie -> H20.5</br>FLAM3H™ v1.9.88 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New H21, H22 or higher**: Each Palette Recipe HDA definition now has its own Help card. For example, you can easily view one using a Python SOP with the following code (_In case you are not familiar with Python and Houdini HDA definitions_):

   ```python
   # The name of the Recipe HDA definition for which you want to display the Help.
   #
   # The following definition lives inside: alexnardini__FLAM3H_f3h_palette.hda
   # so you need that HDA installed into your Houdini's otls directory
   definition_name: str = "alexnardini::Data/f3h_watercolors_on_paper"

   # Get its node type
   definition_node_type: hou.OpNodeType = hou.nodeType(definition_name)

   # Display its Documentation
   hou.ui.displayNodeHelp(definition_node_type)

   # You can also print its internal version number
   print(definition_node_type.definition().version())
   ```

- **Fix H21, H22 or higher**: Some Recipe names in the Palette Recipe definitions for the Apophysis collections were clashing with each other, while others were missing. It is now fixed.
- **Fix**: Fixed a a bug causing the select iterator mini-menu to throw an error if another FLAM3H™ node with a marked iterator was being deleted and then trying to switch iterator with the mini-menu on another FLAM3H™ node.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.1.00 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.1.00)  ##

#### FLAM3H™ v2.1.00 indie -> H22.0 UP</br>FLAM3H™ v2.0.80 indie -> H21.0</br>FLAM3H™ v2.0.55 indie -> H20.5</br>FLAM3H™ v1.9.88 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New H21, H22 or higher**: The palette presets shipped with FLAM3H™ (JSON format) have been now converted into Houdini's native Recipes. They are not as light weight but they take advantage of the internal Recipes system, showup when you right-click on the FLAM3H™ CP tab palette parameter under the recipes sub-menu and showup inside the ramp presets gallery panel which is really nice. They total to 696 palette presets both as JSON and Recipes format (_The JSON format is native to FLAM3H™ and is also used for things like copying and pasting palette presets between different FLAM3H™ nodes, from the Clipboard, or from third-party standalone applications such as Fractorium or Apophysis, and so on_).
- **New**: Updated Git documentation with preview icons of all the FLAM3H™ palette presets: [**Palette presets previews**](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/__FLAM3H_palette_libs/README.md#palette-previews)
- **Fix**: Updated the metadata of all SVG icons to include proper © copyright notices where applicable.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**

#### FLAM3H™USD v0.2.70 indie -> H22.0 UP</br>FLAM3H™USD v0.2.66 indie -> H21.0</br>FLAM3H™USD v0.2.62 indie -> H20.5</br>FLAM3H™USD v0.2.51 indie -> H19.0 to H20 ####

- **Fix**: Updated the metadata of all SVG icons to include proper © copyright notices where applicable.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.75 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.75)  ##

#### FLAM3H™ v2.0.75 indie -> H22.0 UP</br>FLAM3H™ v2.0.60 indie -> H21.0</br>FLAM3H™ v2.0.53 indie -> H20.5</br>FLAM3H™ v1.9.88 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **New**: An additional Detail integer attribute call **`xml_flam3`** is also provided to the xforms handles VIZ geometry so it is easier to check the current Flame preset compatibility.
- **New**: When the Flame the user is working on become not Flam3 compatible, a viewport TAG visualizer is added to the xforms handles VIZ geometry as a visual warning message.
- **Fix**: Xforms handles VIZ geometry Detail attributes names are now lower case.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.72 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.72)  ##

#### FLAM3H™ v2.0.72 indie -> H22.0 UP</br>FLAM3H™ v2.0.58 indie -> H21.0</br>FLAM3H™ v2.0.51 indie -> H20.5</br>FLAM3H™ v1.9.87 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**
- **Updated GIT documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.71 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.71)  ##

#### FLAM3H™ v2.0.71 indie -> H22.0 UP</br>FLAM3H™ v2.0.57 indie -> H21.0</br>FLAM3H™ v2.0.50 indie -> H20.5</br>FLAM3H™ v1.9.87 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

_This update require a restart of Houdini to fully pickup the changes_.

- **New**: Recompiled all **Cvex** code using the latest **H22.0.453** vcc compiler (_No major changes but for piece of mind_).
- **New**: OpenCL SOP nodes and Cvex Wrangle Core nodes now have the ability to use an alternative/temporary Kernel/Cvex file to make it easier to debug/test things without losing the link to the official file being used and compiled by FLAM3H™ by default.
- **OpenCL code updates** 
   - **Fix**: Small numerical improvement in the **CROP** variation when the **Zero** parameter is **On**/_Active_.
- **Small fixes/improvements as part of an ongoing polishing pass.**
   </br>_Worth a mention_:
   - **Fix H22 UP Only**: Improved internals networks custom parameters and icons tooltips.
   - **Fix**: Better primitive path name for the camera sensor packed geometry.
   - **Fix**: Cvex context functions names now matches their respective file names so that they can be compiled in batch easily.
   - **Fix**: The camera sensor was failing to pack a fractal Flame geometry with a very large(_huge_) bounding box. It is now fixed.
   - **Fix**: Smarter handling of the iterators names' rename method when they are added or removed or when saving a Flame with inactive in-between iterators.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.65 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.65)  ##

#### FLAM3H™ v2.0.65 indie -> H22.0 UP</br>FLAM3H™ v2.0.53 indie -> H21.0</br>FLAM3H™ v2.0.46 indie -> H20.5</br>FLAM3H™ v1.9.87 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

_This update require a restart of Houdini to fully pickup the changes_.

- **OpenCL code updates**:
   - **Fix**: fixed a rare edge case in the OpenCL CROP variation.
   - Reverted preview changes and now matching Fractorium's NaN recovery method.
   - Vectorized some functions.
- **Cvex code updates**: Reverted preview changes and now matching Fractorium's NaN recovery method.
- **Updated PTXAS and SASS hardware metrics**

<br>

<del>
- **OpenCL code updates**:
   - non-**F3C** branch of the **Curve** variation now uses a much better `NaN` recovery method to re-seed those samples.
   - Vectorized some functions.
- **Cvex code updates**:
   - non-**F3C** branch of the **Curve** variation now matches the same `NaN` recovery method as in the OpenCL code base.
</del>



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.64 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.64)  ##

#### FLAM3H™ v2.0.64 indie -> H22.0 UP</br>FLAM3H™ v2.0.52 indie -> H21.0</br>FLAM3H™ v2.0.45 indie -> H20.5</br>FLAM3H™ v1.9.86 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

_This update require a restart of Houdini to fully pickup the changes_.

- **Fix**: When the iterators' count parameter was locked, the add iterator button was still adding/removing iterators. It is now fixed.
- **OpenCL code updates**:
   - Variations **Modulus**, **Rings** and **Fan** have been fixed as they had some issues in some cases and/or when negative values where involved (_e.g. `floor()` has been substituted with `trunc()` when using custom `fmod()` implementation._).
   - Variations **Crop** and **Curve** missed a `NaN` check to produce correct results under some edge cases.
- **Small fixes/improvements as part of an ongoing polishing pass**

#### FLAM3H™USD v0.2.65 indie -> H22.0 UP</br>FLAM3H™USD v0.2.61 indie -> H21.0</br>FLAM3H™USD v0.2.57 indie -> H20.5</br>FLAM3H™USD v0.2.51 indie -> H19.0 to H20 ####

- **Small fixes/improvements as part of an ongoing polishing pass**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.61 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.61)  ##

#### FLAM3H™ v2.0.61 indie -> H22.0 UP</br>FLAM3H™ v2.0.49 indie -> H21.0</br>FLAM3H™ v2.0.43 indie -> H20.5</br>FLAM3H™ v1.9.86 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

_This update require a restart of Houdini to fully pickup the changes_.

- **OpenCL code updates**: Can be up to ~8% faster on high-end GPUs (_tested on an Nvidia RTX 4090_).
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.60 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.60)  ##

#### FLAM3H™ v2.0.60 indie -> H22.0 UP</br>FLAM3H™ v2.0.48 indie -> H21.0</br>FLAM3H™ v2.0.42 indie -> H20.5</br>FLAM3H™ v1.9.86 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

_This update require a restart of Houdini to fully pickup the changes_.

- **Fix**: The Crop variation's "**_crop_zero_**" parameter is a boolean but is stored as a float in Houdini. If the value was not **0.0** meant it was active but third-party application where not able to read it as float value (_e.g.: **0.1**_). It is now forced to be **1** if different from **0.0** so that it is compatible with the FLAM3 file format.
- **OpenCL code updates**
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.58 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.58)  ##

#### FLAM3H™ v2.0.58 indie -> H22.0 UP</br>FLAM3H™ v2.0.46 indie -> H21.0</br>FLAM3H™ v2.0.38 indie -> H20.5</br>FLAM3H™ v1.9.86 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

_This update require a restart of Houdini to fully pickup the changes_.

- **OpenCL code updates** 
- **Small fixes/improvements as part of an ongoing polishing pass H22 UP Only**

#### FLAM3H™USD v0.2.64 indie -> H22.0 UP</br>FLAM3H™USD v0.2.60 indie -> H21.0</br>FLAM3H™USD v0.2.56 indie -> H20.5</br>FLAM3H™USD v0.2.50 indie -> H19.0 to H20 ####

- **Fix H22 UP Only**: FLAM3H™USD was not able to set the viewport renderer back to Vulkan. You need Houdini 22.0.422 and up for this fix to take place.
- **Small fixes/improvements as part of an ongoing polishing pass H22 UP Only**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.56 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.56)  ##

#### FLAM3H™ v2.0.56 indie -> H22.0 UP</br>FLAM3H™ v2.0.45 indie -> H21.0</br>FLAM3H™ v2.0.37 indie -> H20.5</br>FLAM3H™ v1.9.86 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

_This update require a restart of Houdini to fully pickup the changes_.

- **New**: FLAM3H™ for _**H20.5**_ and _**H21.0**_ now also have parametric variations parameters tooltips as well dependent variations related pre affine tooltips (Not as beautiful as inside _**H22.0**_ with its new html capable formatting syntax but still very useful).
- **Fix**: OpenCl **Auger** variation was using _`Frequency`_ instead of _`Weight`_ parametric value inside one of its calculations. it is now fixed.
- **Fix**: OpenCl and CVEX **Boarders** variation was not using its _`Weight`_ parameter value inside one of its branches. it is now fixed.
- **Fix**: OpenCl and CVEX **Fisheye** variation was missing an axis swap. It is now fixed.
- **Fix**: OpenCl and CVEX **Pie** variation now matches the probability of slice indexes as in the original Flam3 even tho visually isn't noticeable.
- **OpenCL code updates**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.52 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.52)  ##

#### FLAM3H™ v2.0.52 indie -> H22.0 UP</br>FLAM3H™ v2.0.41 indie -> H21.0</br>FLAM3H™ v2.0.33 indie -> H20.5</br>FLAM3H™ v1.9.85 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

_This update require a restart of Houdini to fully pickup the changes_.

- **New H21.0 UP Only**: Added the ability to enter the Camera SENSOR VIZ mode from the SYS tab TAG icons.
- **Fix**: When the loaded IN Flame preset is being modified on disk, one of the entry was being marked with a double asterisk(**) instead of one(*). It is now fixed.
- **Fix**: The OpenCL **sample_cdf_binary()** function had an error as a regression from one of the preview releases. It is now fixed.
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.49 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.49)  ##

#### FLAM3H™ v2.0.49 indie -> H22.0 UP</br>FLAM3H™ v2.0.38 indie -> H21.0</br>FLAM3H™ v2.0.32 indie -> H20.5</br>FLAM3H™ v1.9.85 indie -> H19.0 to H20 ####

## _The following issue has been fixed starting from H22.0.543_
**Known Issue (Houdini 22.0)**: <i>`an issue in H22.0 allows parameters with a range set (unlocked) to spontaneously alter their slider ranges, affecting the UI/UX. This has been logged with SideFX` ( <u>**`#159157`**</u> ). `Development on the H22.0 branch continues. For immediate stability, please use FLAM3H™ for H21.0 version.`</i>

_This update require a restart of Houdini to fully pickup the changes_.

- **New H22 UP ONLY**: Improved tooltips across the whole UI.
- **New**: Added an [_**OpenCL Hardware Performance Profile**_](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini#opencl-hardware-performance-profile) section for reference.
- **OpenCL code updates** 
- **Updated HDA documentations**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.47 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.47)  ##

#### FLAM3H™ v2.0.47 indie -> H22.0 UP</br>FLAM3H™ v2.0.37 indie -> H21.0</br>FLAM3H™ v2.0.31 indie -> H20.5</br>FLAM3H™ v1.9.85 indie -> H19.0 to H20 ####

- **New H22 UP ONLY**: Parametric variations parameters now have proper UI tooltips with descriptions of what each parameter's component does. Using the new `html` syntax feature makes all the tooltips a pleasure to write and add!
- **New H22 UP ONLY**: Revisited affine coefficients parameters labels and tooltips.
- **New**: Parametric variations parameters now have proper descriptions of what each parameter's component does inside the HDAs documentations.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.44 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.44)  ##

#### FLAM3H™ v2.0.44 indie -> H22.0 UP</br>FLAM3H™ v2.0.36 indie -> H21.0</br>FLAM3H™ v2.0.30 indie -> H20.5</br>FLAM3H™ v1.9.85 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **New H22 Only**: First migration release to: **python 3.13.10** ( _from Python 3.11.7_ ).
- **New H22 Only**: Parameters' tooltips now uses the new html formatting syntax. Too bad Action Button parameters can not take advantage of it in their help/tooltip field.
- **New H22 Only**: New banner image (_Documentation and About box panel_).
- **Fix**: A rare bug preventing FLAM3H™ to clear the FF copy/paste data if also an iterator was not being marked for copying as well. It is now fixed.
- **Python code improvements H22 Only**
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**
- **Updated GIT documentation.**

#### FLAM3H™USD v0.2.62 indie -> H22.0 UP</br>FLAM3H™USD v0.2.60 indie -> H21.0</br>FLAM3H™USD v0.2.56 indie -> H20.5</br>FLAM3H™USD v0.2.50 indie -> H19.0 to H20 ####

- **New H22 Only**: First migration release to: **python 3.13.10** ( _from Python 3.11.7_ ).
- **New H22 Only**: Parameters' tooltips now uses the new html formatting syntax. Too bad Action Button parameters can not take advantage of it in their help/tooltip field.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated GIT documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.37 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.37)  ##

#### FLAM3H™ v2.0.37 indie -> H22.0 UP</br>FLAM3H™ v2.0.35 indie -> H21.0</br>FLAM3H™ v2.0.29 indie -> H20.5</br>FLAM3H™ v1.9.84 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **New**: Added FLAM3H™ for **H22.0** version.
- **New H22.0 Only**: Reworked a little the iterators/FF UI parameter interface.
- **New**: Recompiled all **Cvex** code using the latest **H22.0.368** vcc compiler (_No major changes but for piece of mind_).
- **New**: Updated Houdini version' compatibilities ranges for each HDA (FLAM3H™ and FLAM3H™USD).
- **Fix**: A rare bug preventing to clear the FF marked node data for copy/paste if no iterators were being marked at the same time. It is now fixed.
- **Updated HDA documentation.**
- **Updated GIT documentation.**

#### FLAM3H™USD v0.2.60 indie -> H22.0 UP</br>FLAM3H™USD v0.2.59 indie -> H21.0</br>FLAM3H™USD v0.2.55 indie -> H20.5</br>FLAM3H™USD v0.2.49 indie -> H19.0 to H20 ####

- **New**: Added FLAM3H™USD for **H22.0** version.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.35 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.35)  ##

#### FLAM3H™ v2.0.35 indie -> H21.0 UP</br>FLAM3H™ v2.0.29 indie -> H20.5</br>FLAM3H™ v1.9.84 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **New H21.0 UP ONLY**: It is now possible to switch between **GPU** and **CPU** modes from the GLOBAL tab iterations' icons, read the HDA documentation or their tooltips to know more.
- **Fix**: When saving a Flame out while using the **Blur** variation inside an iterator or FF **PRE** section and loading it back in, FLAM3H™ was setting the standard **Pre_blur** slot instead. It is now fixed.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.33 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.33)  ##

#### FLAM3H™ v2.0.33 indie -> H21.0 UP</br>FLAM3H™ v2.0.28 indie -> H20.5</br>FLAM3H™ v1.9.83 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **New**: Added HDAs dialog script files to the source code.
- **Small fixes/improvements as part of an ongoing polishing pass H20.5 UP ONLY**

#### FLAM3H™USD v0.2.59 indie -> H21.0 UP</br>FLAM3H™USD v0.2.55 indie -> H20.5</br>FLAM3H™USD v0.2.49 indie -> H19.0 to H20 ####

- **New**: Added HDAs dialog script files to the source code.
- **Small fixes/improvements as part of an ongoing polishing pass H20.5 UP ONLY**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.32 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.32)  ##

#### FLAM3H™ v2.0.32 indie -> H21.0 UP</br>FLAM3H™ v2.0.27 indie -> H20.5</br>FLAM3H™ v1.9.83 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **OpenCL variations BWRAPS, MODULUS, CPOW, GLYNNIA, TWINTRIAN, CROP and CELL have been updated/improved. H20.5 UP ONLY**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.31 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.31)  ##

#### FLAM3H™ v2.0.31 indie -> H21.0 UP</br>FLAM3H™ v2.0.26 indie -> H20.5</br>FLAM3H™ v1.9.83 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **Small fixes/improvements as part of an ongoing polishing pass H20.5 UP ONLY**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.30 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.30)  ##

#### FLAM3H™ v2.0.30 indie -> H21.0 UP</br>FLAM3H™ v2.0.25 indie -> H20.5</br>FLAM3H™ v1.9.83 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.28 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.28)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.0.28 indie -> H21.0 UP</br>FLAM3H™ v2.0.23 indie -> H20.5</br>FLAM3H™ v1.9.83 indie -> H19.0 to H20 ####

- **New H20.5 UP ONLY**: The HDA network now has discoverable code snippet parameters the user can hide/unhide with the click of a button. This make it very handy to inspect, modify and cleanup code nodes on the fly.

#### FLAM3H™USD v0.2.58 indie -> H21.0 UP</br>FLAM3H™USD v0.2.54 indie -> H20.5</br>FLAM3H™USD v0.2.49 indie -> H19.0 to H20 ####

- **Small fixes/improvements as part of an ongoing polishing pass H20.5 UP ONLY**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.26 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.26)  ##

#### FLAM3H™ v2.0.26 indie -> H21.0 UP</br>FLAM3H™ v2.0.21 indie -> H20.5</br>FLAM3H™ v1.9.83 indie -> H19.0 to H20 ####

- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.2.57 indie -> H21.0 UP</br>FLAM3H™USD v0.2.53 indie -> H20.5</br>FLAM3H™USD v0.2.49 indie -> H19.0 to H20 ####

- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.25 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.25)  ##

#### FLAM3H™ v2.0.25 indie -> H21.0 UP</br>FLAM3H™ v2.0.20 indie -> H20.5</br>FLAM3H™ v1.9.82 indie -> H19.0 to H20 ####

- **New**: Added text art to sources.
- **New**: Added text art to wrangles.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**

#### FLAM3H™USD v0.2.56 indie -> H21.0 UP</br>FLAM3H™USD v0.2.52 indie -> H20.5</br>FLAM3H™USD v0.2.48 indie -> H19.0 to H20 ####

- **New**: Added text art to sources.
- **New**: Added text art to wrangles.
- **New**: Added proper python module dunder's data and messages.
- **New**: Added about box web links.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.23 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.23)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.0.23 indie -> H21.0 UP</br>FLAM3H™ v2.0.19 indie -> H20.5</br>FLAM3H™ v1.9.81 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **New**: Added proper python module dunder's data messages.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.22 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.22)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.0.22 indie -> H21.0 UP</br>FLAM3H™ v2.0.18 indie -> H20.5</br>FLAM3H™ v1.9.80 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **New**: The variations: **Edisc**, **Escher** and **Fan2** now also have a not flam3 compatible( _!**F3C**_ ) variant.
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.20 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.20)  ##

#### FLAM3H™ v2.0.20 indie -> H21.0 UP</br>FLAM3H™ v2.0.16 indie -> H20.5</br>FLAM3H™ v1.9.79 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

- **Fix H21 UP ONLY**: Updated a few UI icons.
- **Updated HDA documentation H20.5 and H21.0**: Finally got to update some parts of the documentation since the introduction of the GPU mode.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.18 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.18)  ##

#### FLAM3H™ v2.0.18 indie -> H21.0 UP</br>FLAM3H™ v2.0.16 indie -> H20.5</br>FLAM3H™ v1.9.79 indie -> H19.0 to H20 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

- **Fix**: On Creation there were some issues in recognizing the correct starting platform in some of the info messages. It is now fixed.
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.17 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.17)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.0.17 indie -> H21.0 UP</br>FLAM3H™ v2.0.15 indie -> H20.5</br>FLAM3H™ v1.9.79 indie -> H19.0 to H20 ####

- **New H21 UP ONLY**: The SYS tab reframe button/icon now offer the ability to reframe while setting the viewports to Front type. 
- **New**: The variations parametric parameters inside their respective VARS folder inside each iterator and FF are now alphabetically ordered instead of being ordered using their callable index value. This make more sense to the end user.
- **Fix**: When in CPU(Cvex) mode with Motion Blur ON and the viewport TAG ON, switching to GPU mode should have removed the **MB** keyword from the viewport TAG. It is now fixed. 
- **Fix**: When Motion Blur is active and we switch to GPU mode, FLAM3H™ kept generating a fractional amount of the total point count. it is now fixed.
- **Updated OTLs repository structure**
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.14 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.14)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.0.14 indie -> H21.0 UP</br>FLAM3H™ v2.0.13 indie -> H20.5</br>FLAM3H™ v1.9.79 indie -> H19.0 to H20 ####

- **New H21 UP ONLY**: Added GPU Devices informations to the about box.
- **New**: Added ability to cycle through the available GPU iterations presets from the GLOBAL tab OpenCL's icon. You will be able to cycle backward and forward (_H20.5 will only be capable of backward cycling_).
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.13 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.13)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v2.0.13 indie -> H21.0 UP</br>FLAM3H™ v2.0.12 indie -> H20.5</br>FLAM3H™ v1.9.79 indie -> H19.0 to H20 ####

- **New H21 UP ONLY**: xform viz SOLO follow mode now work also when the user change the iterator focus himself (_clicking on a different iterator tab's number with the mouse_) and not only with the SYS select iterator mini-menu (_you need at least H21.0.596 for this feature to work_).
- **New**: Recompiled cvex code using the latest H21.0.700 (_seem nothing has changed but for piece of mind_).
- **Fix**: When saving a Flame with a default name in GPU mode, the iterations number was still being added to the end of the Flame name. It is now fixed.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.11 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.11)  ##

#### FLAM3H™ v2.0.11 indie -> H21.0 UP</br>FLAM3H™ v2.0.11 indie -> H20.5</br>FLAM3H™ v1.9.78 indie -> H19.0 to H20 ####

- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.10 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.10)  ##

#### FLAM3H™ v2.0.10 indie -> H21.0 UP</br>FLAM3H™ v2.0.10 indie -> H20.5</br>FLAM3H™ v1.9.77 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **Fix**: Safer OpenCL memory layout for Xaos data and Shader data. This should prevent rare crashes, if any, on some GPU devices and drivers.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.09 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.09)  ##

#### FLAM3H™ v2.0.09 indie -> H21.0 UP</br>FLAM3H™ v2.0.09 indie -> H20.5</br>FLAM3H™ v1.9.77 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated SRC documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.07 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.07)  ##

#### FLAM3H™ v2.0.07 indie -> H21.0 UP</br>FLAM3H™ v2.0.07 indie -> H20.5</br>FLAM3H™ v1.9.77 indie -> H19.0 to H20 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **Fix**: GPU Rings variation did produce different results from its CPU version (_the reference_). It is now fixed.
- **Fix**: Better memory alignment for the GPU parametrics data. Can now be ~4% faster.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.04 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.04)  ##

#### FLAM3H™ v2.0.04 indie -> H21.0 UP</br>FLAM3H™ v2.0.04 indie -> H20.5</br>FLAM3H™ v1.9.77 indie -> H19.0 to H20 ####

- **Fix**: More native functions in the OpenCL code.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.02 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.02)  ##

#### FLAM3H™ v2.0.02 indie -> H21.0 UP</br>FLAM3H™ v2.0.02 indie -> H20.5</br>FLAM3H™ v1.9.77 indie -> H19.0 to H20 ####

- **New**: Added GPU support also to FLAM3H™ for H20.5.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v2.0.00 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v2.0.00)  ##

#### FLAM3H™ v2.0.00 indie -> H21.0 UP</br>FLAM3H™ v1.9.77 indie -> H19.0 to H20.5 ####

- **New H21 UP ONLY**: Added GPU support.</br>Depending on the GPU device being used in the system, the FLAM3H™ GPU mode (_the default in H21 and up_) can be hundreds of times quicker than the CPU (_Cvex_) mode. Tests using an Nvidia RTX 4090 device show throughput ranging from ~40 to ~140 billion iterations per second, which practically enables the creation of high-quality point clouds with hundreds of millions of points in seconds as well as real-time fractal Flame editing within Houdini. A range of Flame settings were tested across 500 million points at 1024 (_the GPU mode iterations default_) and 2048 iterations, respectively.
- **Fix H21 UP ONLY**: Palette HSV application is now slightly faster.
- **Updated HDA documentation. H21 UP ONLY**
- **Small fixes/improvements as part of an ongoing polishing pass. H21 UP ONLY**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.85 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.85)  ##

#### FLAM3H™ v1.9.85 indie -> H21.0 UP</br>FLAM3H™ v1.9.77 indie -> H19.0 to H20.5 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

- **New**: When reordering iterators while Xaos is **On**/_Active_ FLAM3H™ will now check the density value first and revert back to its default (_500k_) if higher than **2M**(_millions_) already to save on computation.
- **Fix**: Palette HSV application is now slightly faster.
- **Fix**: When in Camera sensor VIZ mode it is now slightly faster.
- **Fix**: Some variations names inside the Fractorium reference dictionary were wrongly written. They are now fixed and FLAM3H™ is now able to properly categorize them (_not **Unknown** anymore_).
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.84 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.84)  ##

#### FLAM3H™ v1.9.84 indie -> H21.0 UP</br>FLAM3H™ v1.9.76 indie -> H19.0 to H20.5 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**
- **Updated GIT documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.83 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.83)  ##

#### FLAM3H™ v1.9.83 indie -> H21.0 UP</br>FLAM3H™ v1.9.75 indie -> H19.0 to H20.5 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

- **Fix H21 UP ONLY**: When rearranging iterators, FLAM3H™ will now update each xaos weights based on the new iterator's order.
- **Fix**: Fixed the second output geo (_xforms handles viz exclusive_) being flipped when iterators count is **0**(_Zero_) and in camera sensor viz mode.
- **Fix**: Fixed the second output geo (_xforms handles viz exclusive_) being flipped when FLAM3H™ was created in a not compatible Houdini version and in camera sensor viz mode.
- **Fix**: Updated FLAM3H™ content references to python class attributes and global variable names.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**
- **Updated GIT documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.82 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.82)  ##

#### FLAM3H™ v1.9.82 indie -> H21.0 UP</br>FLAM3H™ v1.9.75 indie -> H19.0 to H20.5 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.2.50 indie -> H21.0 UP</br>FLAM3H™USD v0.2.46 indie -> H19.0 to H20.5 ####

- **New**: Added about box info panel.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.81 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.81)  ##

#### FLAM3H™ v1.9.81 indie -> H21.0 UP</br>FLAM3H™ v1.9.74 indie -> H19.0 to H20.5 ####

- **New**: The second output now also store a snapshot of the current Flame being worked on into a global detail attribute call: **XML**. This data is a proper Flame preset format and can be copied and pasted into FLAM3H™. It is a small but very handy feature that allow to store a full Flame presets with its handles as representative geo.
- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.2.48 indie -> H21.0 UP</br>FLAM3H™USD v0.2.44 indie -> H19.0 to H20.5 ####

- **Fix**: FLAM3H™USD can now deal with locked parameters.



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.80 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.80)  ##

#### FLAM3H™ v1.9.80 indie -> H21.0 UP</br>FLAM3H™ v1.9.72 indie -> H19.0 to H20.5 ####

- **Fix**: FLAM3H™ can now deal with locked parameters.
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.79 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.79)  ##

#### FLAM3H™ v1.9.79 indie -> H21.0 UP</br>FLAM3H™ v1.9.64 indie -> H19.0 to H20.5 ####

- **Fix H21 UP ONLY**: When iterators are shuffled, the xaos memory history data was not being updated properly. This caused no harm unless the user performed an undo after editing the xaos strings wrongly causing FLAM3H™ to return to the wrong xaos index value instead.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.78 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.78)  ##

#### FLAM3H™ v1.9.78 indie -> H21.0 UP</br>FLAM3H™ v1.9.64 indie -> H19.0 to H20.5 ####

_This update may require a restart of Houdini to fully pickup the changes_.

- **Fix H21.0 UP ONLY**: Fixed an issue where marking a FLAM3H™ node did not clear the previously marked node’s iterator data when iterators were already shuffled. This prevented the system from correctly tracking the mark if the same node was marked again immediately. The issue has now been resolved.
- **Small fixes/improvements as part of an ongoing polishing pass H21.0 UP ONLY.**
- **Updated HDA documentation H21.0 UP ONLY.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.77 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.77)  ##

#### FLAM3H™ v1.9.77 indie -> H21.0 UP</br>FLAM3H™ v1.9.64 indie -> H19.0 to H20.5 ####

_This update may require a restart of Houdini to fully pickup the changes_.

- **Small fixes/improvements as part of an ongoing polishing pass H21.0 UP ONLY.**
- **Updated HDA documentation H21.0 UP ONLY.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.76 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.76)  ##

#### FLAM3H™ v1.9.76 indie -> H21.0 UP</br>FLAM3H™ v1.9.64 indie -> H19.0 to H20.5 ####

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

- **Fix H21.0 UP ONLY**: When reordering iterators (_multi parameters_) FLAM3H™ will now properly updated the marked iterator and/or xfviz SOLO iterator indexes. Handy especially when using the SYS tab select iterator mini-menu.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.75 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.75)  ##

#### FLAM3H™ v1.9.75 indie -> H21.0 UP</br>FLAM3H™ v1.9.63 indie -> H19.0 to H20.5 ####

_This update may require a restart of Houdini to fully pickup the changes_.

- **New**: Added Splash screen on first node instance creation and about box info panel also to FLAM3H™ for **H19.0** to **H20.0** versions.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.74 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.74)  ##

#### FLAM3H™ v1.9.74 indie -> H21.0 UP</br>FLAM3H™ v1.9.61 indie -> H19.0 to H20.5 ####

_This update require a restart of Houdini to fully pickup the changes_.

- **Fix H20.5 to H21.0 UP ONLY**: Improved the pyside panels introduced in **v1.9.73** (Splash screen and About info box).
- **Fix H20.5 to H21.0 UP ONLY**: When loading the FLAM3H™ inside a non supported Houdini version the **About info box panel** will display a black banner image with a red logo icon instead, to reinforce the error state.
- **Fix**: FLAM3H™ for all supported Houdini versions now have their bookmark icons menus python definitions matching, to prevent errors if loaded inside unsopported Houdini versions.
- **Small fixes/improvements as part of an ongoing polishing pass**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.73 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.73)  ##

#### FLAM3H™ v1.9.73 indie -> H21.0 UP</br>FLAM3H™ v1.9.59 indie -> H19.0 to H20.5 ####

- **New H20.5 to H21.0 UP ONLY**: Added splash screen on first node instance creation and about box as well.
- **Small fixes/improvements as part of an ongoing polishing pass**



<br>
<br>







## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.71 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.71)  ##

#### FLAM3H™ v1.9.71 indie -> H21.0 UP</br>FLAM3H™ v1.9.59 indie -> H19.0 to H20.5 ####

- **Fix H21.0 UP ONLY**: Fixed a few small bugs introduced with the preview release's python module updates (regressions).



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.70 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.70)  ##

#### FLAM3H™ v1.9.70 indie -> H21.0 UP</br>FLAM3H™ v1.9.59 indie -> H19.0 to H20.5 ####

- **Fix H21.0 UP ONLY**: Improved a little the UI performance.
- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.
- **Fix**: Fixed a rare bug with the mini-menu select iterator not being updated when a marked iterator of the same number index is being marked and unmarked on two different FLAM3H™ nodes after an undo.
- **Small fixes/improvements as part of an ongoing polishing pass.**

<br>
<br>

</details>

<details>
<summary>
<img src="./icons/iconSVGR.svg" width="64" height="40" style="vertical-align: middle;">
<h1 style="display: inline;">2025 Releases</h1>
</summary>

<br>
<br>

## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.65 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.65)  ##

#### FLAM3H™ v1.9.65 indie -> H21.0 UP</br>FLAM3H™ v1.9.58 indie -> H19.0 to H20.5 ####

- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.64 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.64)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v1.9.64 indie -> H21.0 UP</br>FLAM3H™ v1.9.57 indie -> H19.0 to H20.5 ####

- **New**: Xforms handles viz now have a `@path` attribute that is then used by the **FLAM3H™USD** Lop node in the Solaris context(**USD**) to build layers hierarchy paths.

#### FLAM3H™USD v0.2.44 indie -> H21.0 UP</br>FLAM3H™USD v0.2.40 indie -> H19.0 to H20.5 ####

- **New**: Xforms handles viz are now built with proper layers hierarchy paths thanks to the new `@path` attribute coming from the imported FLAM3H™ data.
- **Fix**: Xforms handles viz were not properly imported/updated when turning iterators **Off** and **On**, same for the finalXform(**FF**). It is now fixed.
- **Fix**: Xforms handles VIZ are now imported as references. This seem to also fix a Houdini crash while editing the PRE/POST affine during Karma interactive updates and the handles imported at the same time (_Karma CPU_).
- **Fix**: OnCreation without any Lop viewers will throw a python: **TypeError**. It is now fixed.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.63 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.63)  ##

#### FLAM3H™ v1.9.63 indie -> H21.0 UP</br>FLAM3H™ v1.9.56 indie -> H19.0 to H20.5 ####

- **Fix**: When deleting FLAM3H™ nodes, the OnDeleted python definition was checking for pinned parameter editors of it and was only un-pinning the first one if found. It is now fixed.
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.62 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.62)  ##

_This updated will require a restart of Houdini to fully pickup the changes_.

#### FLAM3H™ v1.9.62 indie -> H21.0 UP</br>FLAM3H™ v1.9.55 indie -> H19.0 to H20.5 ####

- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.61 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.61)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v1.9.61 indie -> H21.0 UP</br>FLAM3H™ v1.9.54 indie -> H19.0 to H20.5 ####

- **Fix H21.0 UP ONLY**: Improved a little the UI performance, especially when using the Preferences option: **iterator menus bookmark icons**.
- **Fix**: Copy/Paste FLAM3H™ nodes between different Houdini sessions could trigger an AttributeError when running the Zero opacities checks inside the OnLoaded script definition.(_A regression from preview versions_.)



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.60 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.60)  ##

#### FLAM3H™ v1.9.60 indie -> H21.0 UP</br>FLAM3H™ v1.9.54 indie -> H19.0 to H20.5 ####

- **Fix**: When using more than 20 iterators with xaos, FLAM3H™ was setting the limit based on the UI iterators count, and not using the number of active iterators which could have been less than the number of iterators being created. It is now fixed.
- **Fix**: Further HDA contents cleanup and parameters locks and hides.
- **Fix**: Updated/Corrected: [src/FLAM3H__UI_ICON_map.md](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/src/FLAM3H__UI_ICON_map.md)
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.57 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.57)  ##

#### FLAM3H™ v1.9.57 indie -> H21.0 UP</br>FLAM3H™ v1.9.51 indie -> H19.0 to H20.5 ####

- **Fix**: The behavior of the **Cross** and **Curve** variations are also different in Flam3/Apophysis versus Chaotica.
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.56 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.56)  ##

#### FLAM3H™ v1.9.56 indie -> H21.0 UP</br>FLAM3H™ v1.9.50 indie -> H19.0 to H20.5 ####

- **New**: Added a new star icon for the menus and UI warning messages.
- **Fix**: Final cvex compiled file size is ~1kb smaller.
- **Fix**: Fixed an error happening during the compatibility checks with the current Houdini version.

#### FLAM3H™USD v0.2.40 indie -> H21.0 UP</br>FLAM3H™USD v0.2.36 indie -> H19.0 to H20.5 ####

- **New**: Added a new star icon for the UI warning messages.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.55 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.55)  ##

#### FLAM3H™ v1.9.55 indie -> H21.0 UP</br>FLAM3H™ v1.9.49 indie -> H19.0 to H20.5 ####

- **New**: Can be up to ~2% faster. Final cvex compiled file size is also ~50kb smaller.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.54 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.54)  ##

#### FLAM3H™ v1.9.54 indie -> H21.0 UP</br>FLAM3H™ v1.9.48 indie -> H19.0 to H20.5 ####

- **Fix**: The variations: **Handkerchief**, **Heart**, **Spiral**, **Hiperbolic**, **Power**, **Rings**, **Blob**, **Rings2** and **JuliaScope** have been slightly optimized. They are now slightly faster and the final cvex compiled file size is also ~2kb smaller.

#### FLAM3H™USD v0.2.39 indie -> H21.0 UP</br>FLAM3H™USD v0.2.35 indie -> H19.0 to H20.5 ####

- **New**: Flash messages will now appear also in any available Lop viewers. This is handy when working in Solaris with the FLAM3H™USD HDA to better read those messages as the network editor will most likely be covered with parameter editors interfaces.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.53 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.53)  ##

#### FLAM3H™ v1.9.53 indie -> H21.0 UP</br>FLAM3H™ v1.9.47 indie -> H19.0 to H20.5 ####

- **New**: Flash messages will now appear also in any available Lop viewers. This is handy when working in Solaris with the FLAM3H™USD HDA to better read those messages as the network editor will most likely be covered with parameter editors interfaces.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.52 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.52)  ##

#### FLAM3H™ v1.9.52 indie -> H21.0 UP</br>FLAM3H™ v1.9.46 indie -> H19.0 to H20.5 ####

- **Fix**: When checking for all FLAM3H™ nodes opacities, all RIP(_Remove Invalid points_) toggles were being set to **On**/Active if only some of them had its opacity set to **0**(Zero). It is now fixed.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.51 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.51)  ##

#### FLAM3H™ v1.9.51 indie -> H21.0 UP</br>FLAM3H™ v1.9.45 indie -> H19.0 to H20.5 ####

- **New**: When in camera sensor mode the SYS tab Select Iterator mini-menu is now not using the xform handle SOLO mode SVG icons set if any iterator is in SOLO mode. This is to be consistent with all the other menus since when in camera sensor mode the xforms handles are automatically disabled by FLAM3H™ and no menus is using any of their xforms handles SVG icons.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.50 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.50)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v1.9.50 indie -> H21.0 UP</br>FLAM3H™ v1.9.44 indie -> H19.0 to H20.5 ####

- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.49 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.49)  ##

#### FLAM3H™ v1.9.49 indie -> H21.0 UP</br>FLAM3H™ v1.9.43 indie -> H19.0 to H20.5 ####

- **New**: The SYS tab select iterator mini-menu bookmark icons are now capable to signal the iterator being in xform handle viz SOLO mode with a new set of SVG bookmark icons (_when in SOLO mode a small red handle in the botton left corner of the icon will appear_).
- **Updated HDAs documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.47 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.47)  ##

_This is a re-release of the same version with some minor improvements that did not make it in the first attempt_.

#### FLAM3H™ v1.9.47 indie -> H21.0 UP</br>FLAM3H™ v1.9.41 indie -> H19.0 to H20.5 ####

- **New**: Added the ability to output the iterative color point float attribute **`@clr`** (_inside the preferences tab_). The attribute values are computed inside the chaos game and can be useful to post process the output point cloud in many ways.
- **New**: Preference density value parameter now have an action button icon to be reset to its default value.
- **Updated HDAs documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.46 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.46)  ##

#### FLAM3H™ v1.9.46 indie -> H21.0 UP</br>FLAM3H™ v1.9.40 indie -> H19.0 to H20.5 ####

- **New**: Updated about box Fractorium weblink to point to its Github repository instead of the Bitbucked repository.
- **Small fixes/improvements as part of an ongoing polishing pass: H21.0 UP ONLY**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.45 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.45)  ##

_This an only H21 release (FLAM3H™)_.

#### FLAM3H™ ####

- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.44 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.44)  ##

_This an only H21 release (FLAM3H™)_.

#### FLAM3H™ ####

- **Fix H21.0 UP ONLY**: A regression from preview version caused an error when loading back Flames with post affine **On**. It is now fixed.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.43 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.43)  ##

_This an only H21 release (FLAM3H™ and FLAM3H™USD)_.

#### FLAM3H™ ####

- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.
- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.2.38 - Prototype ####

- **Python code improvements H21.0 UP ONLY**: py_flam3usd python 3.11 (_**H21 UP**_) module improvements
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.41 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.41)  ##

_This an only H21 release (FLAM3H™ and FLAM3H™USD) and it will be the only version to be updated from now moving forward_.

#### FLAM3H™ ####

- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.
- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.2.36 - Prototype ####

- **Python code improvements H21.0 UP ONLY**: py_flam3usd python 3.11 (_**H21 UP**_) module improvements



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.39 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.39)  ##

#### FLAM3H™ ####

- **Fix H21.0 UP ONLY**: A regression from preview versions causing an error when switching iterators using the Select Iterator mini-menu while in xf-viz SOLO mode. It is now fixed.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.37 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.37)  ##

#### FLAM3H™ ####

- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.

#### FLAM3H™USD v0.2.35 - Prototype ####

- **Python code improvements H21.0 UP ONLY**: py_flam3usd python 3.11 (_**H21 UP**_) module improvements.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.36 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.36)  ##

#### FLAM3H™ ####

- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.35 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.35)  ##

#### FLAM3H™ ####

- **Fix H21.0 UP ONLY**: a regression from the preview release (_v1.9.33_) causing the CP tab JSON file parameter not being able to generate an automated palette filename when needed. 
- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.33 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.33)  ##

#### FLAM3H™ ####

- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.31 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.31)  ##

#### FLAM3H™ ####

- **New**: Select iterator mini-menu now also print to the statusbar when invoked.
- **New**: Options/Preferences toggles parameters should not be allowed to be animated/keyframed. Added callback script to avoid that.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.29 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.29)  ##

#### FLAM3H™ ####

- **Fix**: sometime when deleting multiple FLAM3H™ nodes in one go while one of them was on display in a pinned Parameter Editor Houdini could raise a parameter' menu error. It is now fixed.

#### FLAM3H™USD v0.2.34 - Prototype ####

- **Fix**: suppressed a statusbar message when the BBOX data node is not being found on node creation and added it to the definition that call it by the user.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.28 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.28)  ##

#### FLAM3H™ ####

- **Updated HDA documentation.**

#### FLAM3H™USD v0.2.33 - Prototype ####

- **New**: When cycling-import through FLAM3H™ nodes, if a pinned Parameter Editor with a FLAM3H™ node parameters on display is present, it will be updated with the newly imported FLAM3H™ node parameters. Same when creating a new FLAM3H™USD node.
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.27 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.27)  ##

#### FLAM3H™ ####

- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.25 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.25)  ##

#### FLAM3H™ ####

- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.23 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.23)  ##

#### FLAM3H™ ####

- **Fix H21.0 UP ONLY**: Fixed a Houdini crash (_only from H21 UP_) when activating the variations menus bookmark icons preference's toggle twice in a row.
- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.21 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.21)  ##

#### FLAM3H™ ####

- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements (_performance_).

#### FLAM3H™USD v0.2.31 - Prototype ####

- **Python code improvements H21.0 UP ONLY**: py_flam3usd python 3.11 (_**H21 UP**_) module improvements.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.20 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.20)  ##

#### FLAM3H™ ####

- **Python code improvements H21.0 UP ONLY**: py_flam3 python 3.11 (_**H21 UP**_) module improvements (_performance and removed redundant code_).
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.17 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.17)  ##

_This is a re-release of the same version with some minor fixes/improvements that did not make it in the first attempt_.

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**

#### FLAM3H™USD v0.2.30 - Prototype ####

- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.16 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.16)  ##

#### FLAM3H™ ####

- **New**: Compiled file size is now ~2kb smaller.
- **Fix**: Improved performance of the TAG data collection.
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.14 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.14)  ##

_This is a re-release of the same version with some minor fixes/improvements that did not make it in the first attempt_.

#### FLAM3H™ ####

- **New**: Added palette lookup samples interpolation methods mini-menu to the CP tab. It support: "**linear**", "**constant**", "**cubic**", "**bezier**", "**bspline**" and only from H20.5 and up "**hermite**" color keys interpolation methods.
- **New H20.5 UP**: Added menu bookmark icons to the CP tab lookup samples bases parameter.
- **New**: Added support for the Fractorium XML key: "**palette_mode**" (_previewsly it was always being set to "linear" on Flame load_). It is now comparing with the new palette lookup samples interpolation methods and decide the one to use on Flame Load.
- **Fix**: On Flame Load, the **RIP** sys option was being mistaken with the **DOFF** sys option. It is now fixed.
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.10 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.10)  ##

#### FLAM3H™ ####

- **New**: The xforms handles VIZ geometries are now always cooked everytime iterators are added or removed. This way they are always ready to be displayed when turned ON.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.09 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.09)  ##

#### FLAM3H™ ####

- **Fix**: solved a rare assertion error when animating the variation's type and the variations menus' bookmark icons were in use.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.08 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.08)  ##

#### FLAM3H™ ####

- **Fix H21.0 UP ONLY**: From Houdini 21.0.489 the SYS tab select iterator mini-menu will work also over the Network Editor's Parameter Dialog displayed when pressing the `p` key.
- **Updated HDA documentation H21.0 UP ONLY.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.07 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.07)  ##

#### FLAM3H™ ####

- **New**: Compiled file size is now ~3kb smaller.
- **Fix**: When attempting to activate the Tag without any Sop viewers accessible, the error was accurately shown in the status bar message, but the functionality name was incorrect. it is now fixed.

#### FLAM3H™USD v0.2.28 - Prototype ####

- **New H21.0 UP ONLY**: Karma XPU has been added to the available renderer list. Although having it is convenient, Karma CPU is still the best option for rendering pure point clouds (_as the one produced by FLAM3H™_).
- **Fix**: The import handles viz' tab/parameters, are only enabled when the renderer of choice is Karma CPU because it seem that Karma XPU does not support curves as flat ribbons yet.
- **Fix**: The parameter: **pxsamples** has been renamed to: **pxsamples_cpu** and for H21 a new one has been added and named: **pxsamples_xpu** specifically to drive Karma XPU pixel samples setting.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.06 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.06)  ##

#### FLAM3H™ ####

- **Updated HDA documentation.**

#### FLAM3H™USD v0.2.23 - Prototype ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.05 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.05)  ##

_This is a re-release of the same version with some minor fixes/improvements that did not make it in the first attempt_.

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.2.22 - Prototype ####

- **New**: Added an Action button to the import FLAM3H™ node path parameter to import and cycle through all of the existing FLAM3H™ node instances one by one. You can move forward or backward through the existing instances.
- **New**: Added validity checks of the imported FLAM3H™ node to some of the UI parameters (toggles, menus and action buttons but not the main params sliders as it was slowing things down).
- **New**: Added validity checks of the imported FLAM3H™ node for all FLAM3H™USD node instances with an imported FLAM3H™ node path during hip file load and during cloning or deleting them, to always be up to date.
- **Fix**: Improved FLAM3H™USD validity checks python definitions.
- **Fix**: in FLAM3H™USD HDA version for H19, the handles and the message geometries did not have a proper materialX shader applied, it is now fixed.
- **Fix**: Tone map presets menu parameter now lives in its own UI tab/folder.
- **Fix**: When the imported FLAM3H™ node was not valid, FLAM3USD was still displaying its point cloud even tho the UI was disabled, it is now fixed.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.04 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.04)  ##

_A restart of Houdini maybe needed for the new changes to correctly pickup_.

#### FLAM3H™ ####

- **New**: When no Sop or Object viewers are available, it will prevent the user to change any of the preferences viewports settings.
- **Fix**: Some of the toggles were not working when the viewers were in the Object context, it is now fixed.
- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.2.10 - Prototype ####

- **New**: If there are several FLAM3H™ nodes, it will always import the one that hasn't been imported by the other FLAM3H™USD nodes when you create a new instance of the FLAM3H™USD node.
- **New**: If the current FLAM3H™USD nodes have already imported all of the exisiting FLAM3H™ nodes, nothing will be imported on creation, leaving the field blank.
- **New**: On creation, any of the FLAM3H™ nodes with density values higher than 50M(_millions_) will be skipped, leaving the field blank. The user can select to import them manually right after the FLAM3H™USD node has been created. 
- **New**: When no Lop viewers are available, it will prevent the user to change any of the preferences viewports settings if Houdini GL mode is being used.
- **Fix**: Improved the python code for many of the existing definitions.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.9.00 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.9.00)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.2.00 - Prototype ####

- **New**: Added Houdini versions' compatibility checks.
- **New**: Added Geometry messages.
- **Fix**: On creation it will load in the first FLAM3H™ node instance if it find one, otherwise it will leave the node path to import empty.
- **Fix**: Improved some parameters tooltips.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.99 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.99)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.1.80 - Prototype ####

_**Emission** parameter is available only from FLAM3H™USD HDA versions for Houdini 19.5 and up_.<br/>
_**Transmission** and **Tone map** parameters are available only from FLAM3H™USD HDA versions for Houdini 20.5 and up_.

- **New H21.0 UP ONLY**: FLAM3H™ **points widths** and Handles VIZ **curves widths** are now controlled by the new **width_scale** parameter introduced in **H21** (_instead of directly modify the geometry with a wrangle node_).
- **New**: Ability to change the imported xforms handles VIZ curves widths. 
- **Fix**: Xforms handles VIZ SOP import node now uses a point instancer method.
- **Fix**: Changing the handles widths parameter now affect also the post affine curves segments.
- **Fix**: The xforms handles curves are now defined as flat ribbons, avoiding visual intersections with the handles knots when scaled up.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.98 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.98)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**

#### FLAM3H™USD v0.1.70 - Prototype ####

- **New**: Added a new MaterialX shader capable of proper point color values accumulation to match what third-party render engines implement as: _build a buffer with the histogram or summation/accumulation of every point in every pixel_ (_**Only available from Houdini 19.5 and up**_).
- **New**: Added the re-frame viewport button icon to the SYS tab.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.96 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.96)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.95 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.95)  ##

#### FLAM3H™ ####

- **Fix**: Improved FLAM3H™ compatibility mechanism to be dependent only from the HDA's PythonModule data, much more elegant and easier to update and make changes in the future.



<br>
<br>






## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.94 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.94)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>





## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.92 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.92)  ##

_This is a re-release of the same version but with some minor updates that were not included in the first attempt._

#### FLAM3H™ ####

- **Fix**: Loading a palette from a XML Flame preset from the Clipboard was not printing the error messages in case the palette was not valid (wrong hex values). it is now fixed.
- **Fix**: Copying a CP palette preset name into the **palette name** string parameter without a valid palette library loaded first was not informing the user with any messages, and only silently pass. it is now fixed.
- **Updated HDA documentation.**



<br>
<br>





## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.90 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.90)  ##

_This is a re-release of the same version but with some minor updates that were not included in the first attempt._

#### FLAM3H™ ####

- **Fix**: Improved auto set xaos procedure.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>





## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.89 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.89)  ##

_This is a re-release of the same version but with some minor updates that were not included in the first attempt._

#### FLAM3H™ ####

- **Fix**: FLAM3H™ was unable to restore its data when removing multiple iterators in one go while one of them being marked or xform handles viz was On or both, throwing a python error ( _e.g. setting the iterators count from 6 to 3 while iterator 5 was marked_ ). It is now fixed.



<br>
<br>





## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.88 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.88)  ##

#### FLAM3H™ ####

- **Fix**: Updated and corrected: [src/py_flam3__UI_PARM_map.md](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/src/py_flam3__UI_PARM_map.md)
- **Fix**: Improved readability of the **UI_PARM_map** source files to make it a little easier to go through and find what you are looking for (FLAM3H™ and FLAM3H™USD).
- **Fix**: Improved readability of all source files **README.md** file.
- **Updated HDA documentation.**



<br>
<br>





## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.86 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.86)  ##

#### FLAM3H™ ####

- **New**: Created Markdown [src/FLAM3H__UI_ICON_map.md](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/src/FLAM3H__UI_ICON_map.md) file. It is a map of each UI parameter with an icon and include all the used icon's information.
- **New**: Updated Markdown [icons/README.md](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/icons/README.md). It now include a set of strings for each icon to help load them within different places inside Houdini.
- **Small fixes.**

#### H21 FLAM3H™USD v0.1.63 - Prototype ####

- **New**: Created Markdown [src/FLAM3HUSD__UI_ICON_map.md](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/src/FLAM3HUSD__UI_ICON_map.md) file. It is a map of each UI parameter with an icon and include all the used icon's information.
- **Small fixes.**



<br>
<br>





## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.85 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.85)  ##

#### FLAM3H™ ####

- **New H21.0 UP ONLY**: Recompiled FLAM3H™ with the latest production buid vcc compiler: 21.0.440.
- **New H21.0 UP ONLY**: Updated H21 custom_node_info to include the HDA version. (FLAM3H™ and FLAM3H™USD)
- **Fix**: Every HDA infos is now pulled from the HDA PythonModule section from everywhere (_custom node info included_), much more elegant.
- **Fix**: Better formatted custom node infos.

#### H21 FLAM3H™USD v0.1.62 - Prototype ####

- **New H21.0 UP ONLY**: Updated custom_node_info to include the HDA version.
- **Fix**: Every HDA infos is now pulled from the HDA PythonModule section from everywhere (_custom node info included_), much more elegant.
- **Fix**: Better formatted custom node infos.



<br>
<br>





## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.82 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.82)  ##

#### FLAM3H™ ####

- **Fix**: When loading hip files with FLAM3H™ nodes inside an incompatible Houdini version it will now display a proper error tag geo and message in the viewport (before it was happening only on node creation).
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.81 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.81)  ##

#### FLAM3H™ ####

- **Fix**: Improved incompatible Houdini versions checks mechanism.



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.80 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.80)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.1.61 - Prototype ####

- **Fix**: Updated karma render settings as the denoiser was not working in H21.



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.79 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.79)  ##

#### FLAM3H™ ####

- **Fix**: When a FLAM3H™ HDA is installed inside an incompatible Houdini version its node will now properly trigger an error message instead of a non related warning message.
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.77 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.77)  ##

#### FLAM3H™ ####

- **New H21.0 UP ONLY**: Added FLAM3H™ and FLAM3H™USD descriptive infos to the new H21 node info window. 
- **Fix**: Improved handling of incompatible Houdini versions.



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.75 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.75)  ##

#### FLAM3H™ ####

- **New H21.0 UP ONLY**: Added FLAM3H™ for **H21** (_initial release_).
- **New H21.0 UP ONLY**: New iterators' control icon to add or delete iterators while still updating their xaos string correctly.
- **New**: When an iterator is in SOLO mode, changing the iterator focus using the SYS tab' select iterator mini menu will also set the selected iterator to be in SOLO mode, allowing you to easily review them one by one automatically.
- **New**: The whole user interface will now be disabled and zero points will be generated when a FLAM3H™ OTL is installed in the incorrect Houdini version. The user will also get an error message informing them of the appropriate Houdini version to use.
- **Fix**: CP Save action button -> [SHIFT+LMB] file chooser had the wrong default file extension to start with, it is now fxed.
- **Fix**: Improved some status bar messages about copying PRE or POST affine values and when resetting them.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**

</br>
</br>

_Some of the small fixes/improvements include_:

- **Fix H21.0 UP ONLY**: The variations menus had varying lengths based on the selected variation's name, it is now of a fixed length as it used to be in preview versions of Houdini.
- Copy/paste menus (_iterators and FF_) now delete their keyframes every time they are executed (_they should not be allowed to be animated_).
- Variation "**_Pt_symmetry_**" has been renamed to: "**_Point sym_**".



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.68 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.68)  ##

#### FLAM3H™ ####

- **New**: Added a H21 note inside the HDA Documentaion->Limitations' chapter.
- **New**: CP and OUT tabs save action button: [SHIFT+LMB] will now open a file chooser if not a valid filepath is present already, otherwise it will open the file explorer to the file location.
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.67 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.67)  ##

_Renamed some files in this Github repository and updated some additional licenses informations_.

#### FLAM3H™ ####

- **Updated HDA documentation.**

#### FLAM3H™USD v0.1.59 - Prototype ####

- **New**: Added documentation license chapter to match the one added inside FLAM3H™.
- **Updated HDA documentation and some parameters tooltips.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.66 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.66)  ##

#### FLAM3H™ ####

- **New**: Added FLAM3H™ documentation license chapter.
- **New**: When opening a file chooser with [SHIFT+LMB] from either the CP or IN tabs, it will now start at the currently loaded file directory location if any.
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.64 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.64)  ##

#### FLAM3H™ ####

- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.63 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.63)  ##

#### FLAM3H™ ####

- **New**: "XML_last_loaded" changes checks against the currently loaded Flame file preset on disk are now scattered into more places across the UI functionalities.
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.61 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.61)  ##

#### FLAM3H™ ####

- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.60 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.60)  ##

#### FLAM3H™ ####

- **Fix**: When saving flames with empty iterator FF name (only in a rare case in H19.x), the iterator FF name was not being built properly. it is now fixed.
- **Fix**: When saving flames with empty iterator's names (only in a rare case in H19.x), the iterator names were not being built properly. it is now fixed.
- **Fix**: When saving flames with inactive iterators while some with a name different from their default name, the iterator number was not being counted properly. it is now fixed.
- **Fix**: Loading Flame presets with only spaces characters as their iterator's names would fail to build a proper name inside FLAM3H™ (_leaving the iterator's names empty_). It is now fixed.
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.57 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.57)  ##

#### FLAM3H™ ####

- **Fix**: Loading hip files with FLAM3H™ nodes in it from a fresh Houdini session did not initialize the xform handles viz viewport wire width value. it is now fixed.
- **Fix**: copy/paste iterator menu's all entrie from another FLAM3H™ node now has the parents dots in its label also in H20.5.
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.55 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.55)  ##

#### FLAM3H™ ####

- **Fix**: The HDA documentation now goes more in-depth on some of the topics that are important for the editing and understanding of fractal Flames.
- **Fix**: Improved some tooltips and their formatting layout.
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.52 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.52)  ##

#### FLAM3H™ ####

- **New**: The OUT Tab file contents menu action button is now also able to save the currently selected OUT Flame preset into the Clipboard.
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.50 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.50)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.47 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.47)  ##

#### FLAM3H™ ####

- **New**: The OUT Tab file contents menu will now print a quick info recap of the flame preset being selected to the status bar and as a flash message. Infos like: iterators/xforms count, if it is using a finalXform(FF), palette colors count and its HSV values if used.
- **Fix**: Some parameters (mostly icon buttons) should not be allowed to be animated/keyframed as they are mainly a frontend interface to control their backend toggle. It is now fixed.
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.45 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.45)  ##

_This release complete a very, very long polyshing period of all that was done in FLAM3H™ up to todays date_.

#### FLAM3H™ ####

- **New**: Added a new chapter to the OUT Tab documentation: `Anatomy of a XML flame file format`.
- **Fix**: Affine scale parameter now clear/delete its keyframes everytime is evaluated. It can not be animated.
- **Fix**: Final cvex compiled file size: ~1kb smaller.
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.42 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.42)  ##

#### FLAM3H™ ####

- **Fix**: When in camera sensor mode, toggling off the "edit render properties" toggle was not restoring the viewport settings prior to entering the camera sensor mode, it is now fixed.
- **Recompiled all cvex code using the latest stable Houdini version: vcc compiler: v20.5.654**
- **Updated HDA documentation.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.40 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.40)  ##

#### FLAM3H™ ####

- **New**: Added action script button to reset the Motion Blur parms to their default values.
- **Updated HDA documentation and some parameters tooltips.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.39 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.39)  ##

#### FLAM3H™ ####

- **Fix**: The Xaos Ui display info message had a typo in one of its keyword arguments causing an error when trying to display it.



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.38 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.38)  ##

#### FLAM3H™ ####

- **Fix**: Changing an iterator's name and then Undoing to the preview name was not updating the SYS tab select iterator menu entries list, it is now fixed.



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.36 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.36)  ##

#### FLAM3H™ ####

- **Fix**: Copy/Paste data menus are now fully evaluated only when their tab is visible improving the UI performance a little.



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.35 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.35)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.33 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.33)  ##

#### FLAM3H™ ####

- **Improved print messages when parametric variation's XML keys are missing.**
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.31 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.31)  ##

#### FLAM3H™ ####

- **Fix**: Silenced a warning message on Flame load for the XML key: color_speed as it is specific to Fractorium.



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.30 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.30)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.28 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.28)  ##

#### FLAM3H™ ####

- **New**: You can now paste only the palette data from a Flame preset stored into the clipboard.
- **New**: When all iterators are inactive or 0(_Zero_) Weight, FLAM3H™ wont generate any points.
- **Updated HDA documentation.**



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.25 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.25)  ##

#### FLAM3H™ ####

- **New**: Iterator's names are now automatically set when they are at their default name, otherwise they will be kept as is.
- **New**: When saving Flames out with disabled iterators, FLAM3H™ will discard them and rename the active one based of their new multi parameter index if they have a default iterator name.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.22 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.22)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.20 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.20)  ##

_This is a migration release to a newer python version, for now to: python **3.11** as of: **Houdini 20.5.x**._<br>
_No much changes yet but it is a start and it will be the way forward._

#### FLAM3H™ ####

- **New**: Started migrating to a newer python version, for now to: **python 3.11** (as of **Houdini 20.5** which is the latest available).
- **New**: FLAM3H™ will now use the appropriate python module version based on the Houdini version being run. 
- **New**: The new updated python module is for **python version 3.11** and it will be used only when run within **Houdini 20.5.x**. 
- **New**: All the older Houdini versions up until **Houdini 19.x.x** will use the FLAM3H™ python module for **python version 3.7**.
- **New**: On first node instance creation, FLAM3H™ will print informations about the python module version being used.



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.15 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.15)  ##

#### FLAM3H™ ####

- **New**: Improved variation's XML key names searches. 



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.14 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.14)  ##

#### FLAM3H™ ####

- **New**: Motion blur XML keys are now checked and corrected if needed on Flame load. 



<br>
<br>




## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.13 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.13)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.1.53 - Prototype ####

- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.12 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.12)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.10 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.10)  ##

#### FLAM3H™ ####

- **New**: If they are missing from the loaded XML data on Flame load, set the OUT renderer settings to its defaults.
- **Small fixes/improvements as part of an ongoing polishing pass.**



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.08 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.08)  ##

#### FLAM3H™ ####

- **Fix**: RIP(Remove Invalid Points), F3C(Flame3 compatibility) and Motion blur were being always activated and set to its default values on flame load even when the loaded Flame did not use them at all, it is now fixed. A regression from versions: [**v1.8.07**](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.07)



<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.07 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.07)  ##

#### FLAM3H™ ####

- **New**: Improved IN XML data correction.
- **Fix**: when loading a Flame from the clipboard and while not using the enumerated menus, the prefix [CLIPBOARD] was not being added to the selected IN preset menu labels.
- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.8.00 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.8.00)  ##

#### FLAM3H™ ####

- **New**: Added an info message to each of the FLAM3H™ HDA sub-network nodes and updated some parameter's tooltips.
- **Updated HDA documentation.**


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.98 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.98)  ##

#### FLAM3H™ ####

- **Fix**: When in viewport Dark mode, adding new Sop viewers to the current Houdini desktop and creating a new FLAM3H™ node right after was not updating the available viewers data, loosing track of the old Sop viewers stashed Color Scheme and cam data. it is now fixed.
- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.1.52 - Beta ####

- **Fix**: When in viewport Dark mode, adding new Lop viewers to the current Houdini desktop and creating a new FLAM3H™USD node right after was not updating the available viewers data, loosing track of the old Lop viewers stashed Color Scheme and cam  data. it is now fixed.
- **Small fixes/improvements as part of an ongoing polishing pass.**

<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.94 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.94)  ##

#### FLAM3H™ ####

- **Python code improvements.**
- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.90 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.90)  ##

#### FLAM3H™ ####

- **Updated HDA documentation.**


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.88 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.88)  ##

#### FLAM3H™ ####

- **Fix**: IN infos stats heading parameter is now controlled by the FLAM3H™ python module.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.85 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.85)  ##

#### FLAM3H™ ####

- **Fix**: Paste a flame render properties from the clipboard was not working anymore (a regression from preview versions).


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.84 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.84)  ##

#### FLAM3H™ ####

- **Fix**: After fixing some more rounding errors in other variations, the new Elliptic implemented in v1.7.83 now produce the correct result at 64bit as in: [Improved Elliptic](https://mathr.co.uk/blog/2017-11-01_a_more_accurate_elliptic_variation.html)


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.83 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.83)  ##

#### FLAM3H™ ####

- **Fix**: Added an improved Elliptic version which helps with rounding errors.


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.82 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.82)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.80 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.80)  ##

#### FLAM3H™ ####

- **Fix**: CP palette save action button did not have the new icon name properly wired. (a regression from preview version)
- **Fix**: Updated variation DISC2 precalc inside its HDA compiled parametric wrangle core.
- **Fix**: Final cvex compiled file size: ~2kb smaller.


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.77 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.77)  ##

#### FLAM3H™ ####

- **New**: When entering the Camera Sensor Viz mode while in viewport xforms handles VIZ mode, the xforms handles will be hidden and the camera sensor frame outline will be of color Yellow if not in solo mode and of color Red if in solo mode.
- **New**: Added a new intro image to the HDA Documentation.
- **New**: Added a new illustration to the HDA Documentation for the Camera Sensor VIZ outline.
- **New**: New icon for the copy/paste data for when the marked iterator is active.
- **New**: New icon for the copy/paste data for when the marked FF is active.
- **Fix**: Renamed all the HDA's extra files icons to be prefixed with: "**`icon_`**"
- **Fix**: Renamed all the HDA's extra files geometry to be prefixed with: "**`geo_`**"
- **Fix**: Renamed the main python module file to have the minimum python version to run with baked into the file name.
- **Fix**: Updated python module creation to use the new main python module file name.
- **Fix**: Final cvex compiled file size: ~15kb smaller.
- **Updated HDA documentation.**


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.60 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.60)  ##

#### FLAM3H™ ####

- **New**: The camera sensor viz now have an outline.
- **New**: If entering the camera sensor viz while in xform handles viz, the camera sensor viz outline will be red to signal it.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.55 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.55)  ##

#### FLAM3H™ ####

- **New**: New bookmark icon for the sys tab select iterator menu entrie for when an iterator is OFF and marked. Now in line with the others.
- **New**: New copy/paste menu entries icons. Now when the marked iterator is OFF or when is zero weight uses the same icons as the sys tab select iterator menu's bookmark icons. Now in line with the others.
- **New**: New FF menu copy/paste icon when the marked FF is OFF. Now in line with the others.
- **Updated HDA documentation.**


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.51 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.51)  ##

#### FLAM3H™ ####

- **New**: When copy/paste affine values between iterators/FLAM3H™ nodes, if they are at their defaults the post affine will be automatically turned OFF.
- **New**: When copy/paste affine values between FF/FLAM3H™ nodes, if they are at their defaults the post affine will be automatically turned OFF.
- **New**: FLAM3H™ will now check if the iterators/FF post affine are at their default values on hip file load and turn the post affine OFF if so.
- **Updated HDA documentation.**


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.47 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.47)  ##

#### FLAM3H™ ####

- **Fix**: When resetting an iterator to its defaults it will now properly reset all its parametric variation's parameters (PRE, VAR and POST).
- **Fix**: When resetting an FF(finalXform) to its defaults it will now properly reset all its parametric variation's parameters (PRE, VAR and POST).


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.45 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.45)  ##

#### FLAM3H™ ####

- **Fix**: Density parameter and its preset menu are now cleared from any keyframes every time they are set.
- **Fix**: Removed prints to the console if an invalid file path is entered inside the CP, IN and OUT tabs as the menu presets message is more than enough and just more elegant by itself.
- **Fix**: Density can now be animated only from the preferences tab density parameter.
- **Fix**: When FLAM3H™ reset the color correction curves data/parameters it will now also delete their keyframes.
- **Fix**: When FLAM3H™ reset the affine values (PRE or POST) it will now also delete their keyframes.
- **Fix**: When FLAM3H™ copy data between the affine (from PRE to POST and viceversa) it will now also delete their keyframes before copying.
- **Fix**: When copy/paste data between iterators/FF FLAM3H™ will now delete all keyframes before copying the values.
- **Fix**: When swapping an iterator PRE variations it will now be able to swap also if they have keyframes and/or expressions.
- **Fix**: When swapping the FF POST variations it will now be able to swap also if they have keyframes and/or expressions.
- **Fix**: XML xf_color_speed's key is now officially a @property of: class out_flame_xforms_data(out_flame_utils):


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.35 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.35)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**

#### FLAM3H™USD v0.1.50 - Beta ####

- **Fix**: Fixed a potential error on hip file load.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.33 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.33)  ##

#### FLAM3H™ ####

- **Fix**: Removed two parameters from the FLAM3H™ UI IN tab renderer settings folder and now using only one controlled by the python's FLAM3H™ module.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.30 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.30)  ##

#### FLAM3H™ ####

- **Fix**: Added some parachutes if something goes wrong while loading the Palette data.
- **Fix**: Removed an error message in the descriptive parameter if something goes wrong when loading the Palette data and used a print() to console instead, its cleaner.
- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.27 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.27)  ##

#### FLAM3H™ ####

- **Fix**: When activating the OUT options "Flame name inherit on Load" toggle, if the current FLAM3H™ iterations number was different from the one stored into the loaded IN Preset name it was not updating it.
- **Fix**: Improvements of the json palette presets loading into FLAM3H.
- **Fix**: Improvements of the palette conversion from hex to rgb on Flame Load.
- **Fix**: Suppressed a flash message about the Render properties being copied on Flame Load.
- **Fix**: Suppressed a window messsage in case of invalid hex values from a loaded Flame preset palette data.
- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.22 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.22)  ##

#### FLAM3H™ ####

- **New**: Added the OUT tab option toggle: "Flame name inherit on Load". Cause the OUT Flame name parameter to automatically be set to the name of the loaded flame preset. It is OFF by default.
- **Fix**: Switching Flame files was triggering a message about the node user data updates if the new file loaded preset was the same name as the one currnetly loaded before switching.
- **Fix**: When a valid Flame file was already loaded, loading an invalid Flame file right after was triggering a message about the node user data updates.
- **Fix**: When resetting to the default Sierpiński triangle the OUT flame name's iteration number was not being updated.
- **Fix**: When the iterators count is set to 0(Zero) the OUT flame name's iteration number was not being updated.
- **Fix**: The IN tab option: "copy render properties on Load" is now ON by default.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.12 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.12)  ##

#### FLAM3H™ ####

- **New**: Copy/paste of the Sensor and Render settings data now work also when a Flame preset has been loaded from the clipboard.
- **New**: In case of hand made modifications to the loaded XML Flame preset file, some of the FLAM3H™ UI toggles will now also force an updated of the IN Flame stats infos.
- **Fix**: Suppressed some flash messages firing on hip file load.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**

#### FLAM3H™USD v0.1.48 - Beta ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.07 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.07)  ##

#### FLAM3H™ ####

- **Fix**: Reinforced context aware options and messages.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**

#### FLAM3H™USD v0.1.45 - Beta ####

- **Fix**: Reinforced context aware options and messages.
- **Fix**: New icons.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.04 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.04)  ##

#### FLAM3H™ ####

- **Fix**: Better messages for contex aware functionalities.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**

#### FLAM3H™USD v0.1.40 - Beta ####

- **Fix**: This is now officially and internally marked as: Beta
- **Fix**: Less invasive on_create actions.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.01 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.01)  ##

#### FLAM3H™ ####

- **Fix**: Fixed a rare Xaos bug on Flame load introduced with the preview version: [**v1.7.00**](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.00) - It was sometime setting the first xaos value on the first iterator to '0'(Zero) when all Xaos values were supposed to be '1'(One).


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.7.00 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.7.00)  ##

#### FLAM3H™ ####

- **New**: Xaos command string: typo checking, auto-corrections and undos. Retrieve from history can now retrieve single and multiple entries instead of the entire Xaos string for the selected iterator.
- **New**: Xaos command string: you can now type a single floating point value to fill all entries with it (before you could only type integers).
- **Updated HDA documentation.**

#### FLAM3H™USD v0.1.37</ins> ####

- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.97 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.97)  ##

#### FLAM3H™ ####

- **Fix**: Post affine xform handle viz offset segment is now properly cast as: **polyline** instead of **poly**.
- **Fix**: Post affine xform handle viz offset segment is now properly positioned in the same plane as the main handle.
- **Fix**: First node instance was not cooking/compiling if no Sop viewers were present in the current desktop.
- **Fix**: Corrected some context checking and messages.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**

#### FLAM3H™USD v0.1.35 ####

- **New**: With Houdini versions higher than 19.0.x you can now import and render the xforms handles viz using Karma.
- **New**: Addded checking for the validity of the imported FLAM3H™ node.
- **Fix**: Reinforced viewers context checks.
- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.91 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.91)  ##

_This update is all about FLAM3H™USD._

#### FLAM3H™USD v0.1.25 ####

- **New**: Added validity check for the imported FLAM3H™ node.
- **New**: Added action button to reset the Widths parameter to its default value.
- **New**: Added action button to reset houdini GL viewport point size parameter to its default value.
- **New**: Added action button to reset FLAM3H™ shader parameters to their default values.
- **New**: Added action button to reset Karma pixel samples parameter to its default value.
- **New**: Added: **py_flam3usd_UI_PRM_map.md** mark down file to this repository.
- **Fix**: Improved USD hierarchy build.
- **Fix**: Improved UI and UX.
- **Fix**: FLAM3USD Corrected about box code python version used (always display the least needed).
- **Small fixes/improvements**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.90 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.90)  ##

#### FLAM3H™ ####

- **New**: Camera Sensor viz and xforms handles viz now check each available viewer's type before performing any operations. If any of the viewers is in **Lop** context it will be ignored.
- **Fix**: Xforms handles viz wire settings will now only affect viewers belonging to the **Sop** context. 
- **Fix**: Viewport preferences point type will now only affect viewers belonging to the **Sop** context. 
- **Fix**: Viewport preferences point size will now only affect viewers belonging to the **Sop** context. 
- **Fix**: Dark mode will now only affect viewers belonging to the **Sop** context. 


#### FLAM3H™USD v0.1.15 ####

- **Fix**: Python code has been structured the same as the big brother FLAM3H™ so to facilitate future updates.
- **Fix**: Viewport preferences point type will now only affect viewers belonging to the **Lop** context. 
- **Fix**: Viewport preferences point size will now only affect viewers belonging to the **Lop** context. 
- **Fix**: Dark mode will now only affect viewers belonging to the **Lop** context. 
- **Fix**: Set hydra renderer menu will now only set viewers belonging to the **Lop** context.
- **Fix**: FLAM3H™USD documentation ICON is now properly displayed.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.84 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.84)  ##

#### FLAM3H™ ####

- **New**: FLAM3H™ will now check if the user is in Solaris/LOP context or not prior to activate the Camera Sensor mode.
- **Fix**: Motion blur viz was not working. (a regression from preview version: v1.6.82)
- **Updated HDA documentation.**

#### FLAM3H™USD v0.1.0 ####

_This simple utility node got an upgrade._

- **New**: New import location from within the selected FLAM3H™ node. This will prevent the xform handles viz and the camera sensor bbox geometries to show up in Solaris/Lop.
- **New**: New materialX shader for Karma CPU. Simple and will allow to perform Gamma and HSV corrections on the fly.
- **Fix**: Revisited UI a little.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.82 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.82)  ##

#### FLAM3H™ ####

- **Fix**: _Motion Blur_ is now initialized directly within the main function making it ~30% faster to compute when active.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.81 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.81)  ##

#### FLAM3H™ ####

- **Fix**: Enumerated presets menus now start to count from **1**.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.80 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.80)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**

<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>

</details>

<details>
<summary>
<img src="./icons/iconSVGR.svg" width="64" height="40" style="vertical-align: middle;">
<h1 style="display: inline;">2024 Releases</h1>
</summary>

<br>
<br>

## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.78 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.78)  ##

#### FLAM3H™ ####

- **Fix**: New Dark mode method, it is more accurate and scale better to new modes like for example the DarkGrey mode introduced in H20.x. It now also print more targeted status bar messages.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.77 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.77)  ##

#### FLAM3H™ ####

- **Fix**: Missing variations text message lines now ends with a comma(**,**) unless it is the last line in the message which will end with a dot(**.**).
- **Fix**: Smaller compiled file size, almost 40kb saved.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.76 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.76)  ##

#### FLAM3H™ ####

- **Fix**: Xoas.h had a missing return statement even tho it was still able to correctly return the proper idx but for the sake of correctness it has been fixed.
- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.75 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.75)  ##

#### FLAM3H™ ####

- **Fix**: Output path check messages now understand if they run from the IN or the OUT tab. Before was always from the OUT tab.
- **Fix**: Loading a hip file with multiple FLAM3H™ nodes and a marked iterator was not recognizing the marked iterator as the other nodes init script was clearing out that data. It is now fixed.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>



## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.65 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.65)  ##

_This release is a tentative: **Final** as of **H20.5.x**:_

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.63 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.63)  ##

#### FLAM3H™ ####

- **New**: When the xforms handles VIZ mode is ON, the density presets menu entries will display a small red handle to indicate the density values the xforms handles VIZ mode will keep being active.
- **Fix**: When in xforms handles VIZ mode, if the density value is raised above 5M(_millions_) points, the related UI icons will be disabled as well.
- **Fix**: Updated xforms handles VIZ icons parameters tooltips.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.60 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.60)  ##

#### FLAM3H™ ####

- **Fix**: First node instance creation time is now twice as fast.
- **Fix**: The overall responsiveness of the tool while editing feel a bit faster.
- **Fix**: Fixed FLAM3H™ warning messages' node not being updated in the preview version/release.
- **Fix**: Viewport xforms handles VIZ are a bit faster.
- **Fix**: Viewport TAG is a bit faster.
- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.50 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.50)  ##

#### FLAM3H™ ####

- **New**: ~**5%** faster (_All iterators,FF and parametrics variations parameters data are now pre-computed_).
- **New**: A new way of query parametric parameters values made the tool more responsive and a bit more interactive while editing.
- **New**: New viewport xforms handles VIZ implementation. It is now many times faster.
- **New**: Viewport xforms handles VIZ now turn dashed when an iterator(_or FF_) POST affine is activated.
- **New**: Viewport xforms handles VIZ now allow each iterator to be viz in SOLO mode (_only display the selected iterator's viewport handle_).
- **New**: Viewport xforms handles VIZ now allow the FF to be viz in SOLO mode (_only display the FF viewport handle_).
- **New**: Added the viewport' preferences tab option: **wire width** to control the curve thickness of the viewport xforms handles VIZ.
- **New**: When an iterator(_or FF_) POST affine is activated, an extra knot in the viewport handle VIZ is created to represent its post affine' pivot/offset.
- **New**: Viewport xforms handles VIZ will be visible up to a density value of 5M(millions) max and they will be hidden beyound that.
- **New**: When entering the viewport handles VIZ mode, FLAM3H™ will now store all viewport wire widths data and restore everything upon exiting the mode assuming no other FLAM3H™ node in the scene has the mode ON.
- **New**: Added the ability to copy/paste sections of an affine between PRE and POST affine and viceversa, for example only the **X** and **Y** or only the **O** or only the **Rot** value.
- **Fix**: The viewport xforms handle knot geometry had an overlapping primitive. it is now fixed.
- **Fix**: FLAM3H™ now handle some of the checks to a new one-off cvex node instead of querying the incoming FLAM3H™ point cloud.
- **Fix**: If more than 20 iterators are created while Xaos is active(_current limit with Xaos_), FLAM3H™ now won't generate any points.
- **Fix**: Loading a hip file with a FLAM3H™ node from a fresh houdini session was causing a python's **AttributeError** when attempting to reset to the default Sierpinski triangle. It is now fixed.
- **Fix**: Fixed viewport TAG not being able to read and display some data.
- **Fix**: Re-built viewport TAG using pre-stored data. It is now many times faster.
- **Fix**: Fixed FF variations: "BLOB" and "SUPERSHAPE" having their arguments in the wrong order inside: "flameff.h" file.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.10 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.10)  ##

_This is the last update of 2024, after a very long time of development and unit test (**years**) it is now considered in good shape ;D_

#### FLAM3H™ ####

- **New**: Global tab -> Density menu action button icon can now set also lower tier presets: 300k, 200k, 100k points.
- **Fix**: Compiled "cvex_TheFractalFlameAlgorithm.vex" file size is now ~14kb smaller.
- **Fix**: Fixed a very, very small difference in the MODULUS variation between FLAM3H™ and the official one.
- **Fix**: It can be slightly faster, depend on how the processed Flame is constructed. 
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.09 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.09)  ##

#### FLAM3H™ ####

- **New**: New SYS tab "viewport handles VIZ" icon.
- **Fix**: Improved a little the Global tab.
- **Fix**: When entering the Sensor viz mode, the viewport handles viz icon will now switch to a disabled empty star.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.06 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.06)  ##

#### FLAM3H™ ####

- **New**: Added viewport handles VIZ icons to the SYS Utils' tab; Much more handy!
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.05 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.05)  ##

#### FLAM3H™ ####

- **Fix**: Some xforms handles compiled cvex files size are now smaller(~40% smaller).
- **Fix**: The xforms handles geo transformations are a bit faster.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.02 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.02)  ##

#### FLAM3H™ ####

- **Fix**: iterators viewport xforms handles geo transformations is now many, many times faster.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.01 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.01)  ##

#### FLAM3H™ ####

- **Fix**: viewport xforms handles knots now have a non-uniform scale, indipendent from each other allowing for a better scale computation during shear/stretching.



<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.6.00 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.6.00)  ##

#### FLAM3H™ ####

- **New**: Added the ability to preview the xforms handles in the viewport. You can toggle it ON or OFF in the preferences options under: general tab. These handles are not editable and serve only a VIZ purpose. They will be helpful to better grasp how the affine values (PRE and POST affine) are acting over each iterator/FF of the fractal Flame. They are meant to be a VIZ of manipulators as found in other fractal flame editors out there. (_it is a work in progress_)
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**

_Some of those small fixes/improvements include_:

- **Fix**: When an iterator Xaos string is invalid, the FLAM3H™ compile block node warning message was reporting the wrong iterator number. It is now fixed.
- **Fix**: When a negative value was left inside an iterator Xaos string, the FLAM3H™ compile block node warning message was reporting the wrong iterator number. It is now fixed.
- **Fix**: When there are ZERO iterators, the FLAM3H™ compile block node warning message will now properly state: ZERO iterator and not the iterator number 1 warning message like before.
- **Fix**: Corrected some python definition doc-strings. - (_an ongoing effort_).
- **Fix**: Improved and updated some parameter's tooltips. 


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.98 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.98)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.97 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.97)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.96 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.96)  ##

#### FLAM3H™ ####

- **New**: Added ArchViz High Quality palette libraries.
- **New**: Added Portraits High Quality palette library.
- **New**: Added MultiVibrant Super High Quality (1024 color keys) palette library.
- **New**: It is now possible to copy the selected palette preset name (if any) into the palette name string parameter field.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.95 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.95)  ##

#### FLAM3H™ ####

- **New**: Added 3(three) new High Quality palette libraries with one derived from Super Heros characters with 50s colors.
- **Small fixes/improvements as part of an ongoing polishing pass.**

_Some of those fixes/improvements include_:

- **Fix**: When the OUT "add iterations to Flame name" toggle is OFF, it will still auto-correct the Flame name if any.
- **Fix**: The Palette name parameter now run an auto-correction string to behave the same way as the OUT Flame name string parameter.
- **Fix**: Updated and corrected all python definitions doc-strings - (_an ongoing effort_).
- **Fix**: Updated and corrected all python definitions type-hints  - (_an ongoing effort_).


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.93 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.93)  ##

#### FLAM3H™ ####

- **New**: Added 2(two) new High Quality palette libraries.
- **Fix**: CP and IN tab presets file path data initialization has been updated.
- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.90 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.90)  ##

#### FLAM3H™ ####

- **Fix**: Optimized density menu presets' bookmark icons (about half the file size) making the menu a bit faster to build when you click on it.
- **Fix**: Density presets menu's bookmark icons are now right aligned giving more sense of scale/progression while reinforcing the feeling of a boundary between the menu labels.
- **Fix**: When there are ZERO iterators, the density preset menu now only possess an empty icon without the three dots label (...) giving more a sense of being empty.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.88 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.88)  ##

#### FLAM3H™ ####

- **New**: New global tab layout and its new density menu workflow; much lighter and pleasant to the eyes and takes up less UI space. You can still set a custom density value from inside the preferences tab.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.85 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.85)  ##

#### FLAM3H™ ####

- **Fix**: Remap "pre_gaussian_blur" on Flame load is now fully automatic and its IN option's toggle has been removed.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.84 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.84)  ##

#### FLAM3H™ ####

- **New**: The density presets menu entries now have new bookmark icons to identify the different ranges.
- **Fix**: The CP palette lookup samples menu entries are now only from 256 to 1024 samples.
- **Fix**: Revisited the IN presets menu labels when there are ZERO ITERATORS.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.82 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.82)  ##

#### FLAM3H™ ####

- **Fix**: Fixed a not defined index variable that casued an error when resetting an iterator to its defaults (bug introduced in one of the preview versions).


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.81 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.81)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.80 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.80)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.78 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.78)  ##

#### FLAM3H™ ####

- **Fix**: improved copy/paste edge case handling. Now that case is being run once until it need to update again, having less impact on the UI performance.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.77 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.77)  ##

#### FLAM3H™ ####

- **New**: Allow to reload an hip file with marked iterator or FF and pick up from there.
- **Fix**: Fixed a rare bug causing a wrong message in the copy/paste iterator mechanism.
- **Fix**: Fixed edge case so we don't have marked iterators in multiple FLAM3H™ node's "select iterator" mini-menus.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.74 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.74)  ##

#### FLAM3H™ ####

- **Fix**: More Presets menus update/refresh sneaked into toggles and other places.
- **Fix**: Grouped many toggle resets and wrapped all of them into list comprehensions.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.72 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.72)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.70 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.70)  ##

#### FLAM3H™ ####

- **Fix**: Forced the Preset menus to be updated and refreshed from few other places, like for example inside the reframe Viewport SYS icon definition.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.68 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.68)  ##

#### FLAM3H™ ####

- **Fix**: Undos now work again. They work flawlessly in H20.5
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.66 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.66)  ##

#### FLAM3H™ ####

- **New**: The OUT Flame preset Palette 256+ option is now one and global inside the preferences tab. It will Enable/Disable this feature for the OUT Flame preset save option. Since this implementation has been crafted to be used in tandem with Fractorium, there are no reasons to toggle this option OFF as Fractorium can handle Flame presets with more than 256 color keys.
- **New**: When the preferences **palette 256+** toggle is ON(it is by default) the text **[256+]** at the end of the SYS tab will appear, and when OFF it will disappear.
- **New**: The CP palette is now always saved with its **palette 256+** option ON as there are no reasons to limit it for just the palette preset data.
- **New**: The CP options tab has been removed. The option **palette hsv** was not really needed for the CP palette save as the HSV values are saved along with the palette data and used on load if found.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.64 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.64)  ##

#### FLAM3H™ ####

- **Fix**: During a Flame preset load it will now checks against multiple color correction curves data defaults.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.62 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.62)  ##

#### FLAM3H™ ####

- **Updated/Corrected HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.60 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.60)  ##

#### FLAM3H™ ####

- **New**: From the OUT render color correction curves folder, you can now copy only the cc curves from the loaded IN Flame preset.
- **Fix**: The OUT color correction curves folder content is now properly setup internally for its default values and the folder name font won't be **bold** anymore when at default.
- **Fix**: The OUT color correction curves folder tip icon's parameters (Blue stars) now have proper labels that show up when the mouse is hovered over.
- **Fix**: When loading Flame presets in, FLAM3H™ now make better decisions about what palette lookup sample value to choose.
- **Fix**: The affine's Scale parameter ranges are now between 0.975 and 1.025 to allow for more precise and small value changes when modified using the slider.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.56 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.56)  ##

#### FLAM3H™ ####

- **Fix**: def get_ramp_keys_count(...) will now return a minimun of 128 color keys on save (before it could have been 64 but in some cases it was not enough)
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.55 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.55)  ##

#### FLAM3H™ ####

- **Fix**: When loading hip files with older version of FLAM3H™ their color correction curves values were nulls resulting in a black image when saving the Flame out and load it in Fractorium and others. It will now set them to their default values on load if needed.
- **Fix**: When saving out a palette with more than 256 color keys, will now always store the lookup sample value if greater than the number of the color keys, otherwise store the nearest lookup sample value that is greater than the number of color keys in the palette.
- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.54 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.54)  ##

#### FLAM3H™ ####

- **Fix**: Only the color correction curves different from their default values will be listed inside the IN infos render properties.
- **Fix**: In infos CC detection was not using the preset_id index to compare color correction curves values.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.53c indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.53c)  ##

#### FLAM3H™ ####

- **Fix**: IN tab Infos now shows if a loaded Flame preset uses color correction curves values different from default. Below the Palette count info line the text: *CC* will appear if so.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.53b indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.53b)  ##

#### FLAM3H™ ####

- **Fix**: The OUT render color correction curves folder was missing an header's toggle to signal when a color correction was Active(ON) or at its default values(OFF).
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.53 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.53)  ##

#### FLAM3H™ ####

- **Fix**: When the IN option toggle "copy render properties on Load" was ON, it was not copying the data into the OUT render properties. It is now fixed.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.52 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.52)  ##

#### FLAM3H™ ####

- **New**: FLAM3H™ can now handle Fractorium color correction curves when the flame preset you are loading have it. If not, default values (no color correction) will be used instead. When saving the flame out from FLAM3H, the stored color correction curves will be saved back into the flame preset file so that the original color correction done in Fractorium won't be lost anymore.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.50 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.50)  ##

#### FLAM3H™ ####

- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.45 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.45)  ##

#### FLAM3H™ ####

- **New**: Added menu label for when an IN flame from the clipboard is loaded but an invalid file path is being entered in the IN file path parameter.
- **New**: When activating the OUT option: palette 256+ toggle FLAM3H™ will let the user knows if the current palette posses enough colors and give some infos.
- **New**: When adding more than 256 color keys to the palette, if the OUT options toggle: palette 256+ is ON, FLAM3H™ will let the user know. Same when from more than 256 color keys we go back to 256 or less.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.42 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.42)  ##

#### FLAM3H™ ####

- **Updated HDA documentation.**: Added the use of badges to signal some parameters' types and their scope. It make easier and clear to spot what you are looking for and to gather a quick understanding of it at glance.
- **Updated HDA documentation.**: Added a Badges section to the documentation.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.41 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.41)  ##

#### FLAM3H™ ####

- **Fix**: When loading a flame preset from the clipboard while a valid locked flame library was already loaded, deleting the file path string will leave the text: "-> LOCKED" inside the Flame stats. It will now be removed.
- **Fix**: When a flame preset from the clipboard is loaded, trying to load an invalid flame file would toggle the isValidPreset check OFF causing the clipboard flame stats to disappear. It is now fixed.



<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.39 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.39)  ##

#### FLAM3H™ ####

- **New**: The palette action button is now multipurpose allowing you to also only remove and clear all keyframes/expressions if any are present in both the Palette and the HSV Palette.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.37 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.37)  ##

#### FLAM3H™ ####

- **Fix**: Loading Palette presets is now much, much faster.
- **Fix**: Splitted some large Palette lib files into smaller sets per file.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.35 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.35)  ##

#### FLAM3H™ ####

- **Fix**: Fixed a bug that prevented the HDA definition to being matched in H20.5, throwing an error and making impossible to edit, update and save the tool anylonger.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.33 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.33)  ##

#### FLAM3H™ ####

- **New**: You can now copy only the Render Properties of a Flame preset from the Clipboard. This is being added because it is handy to tweak the render settings let say in Fractorium and just copy and paste them from the clipboard into FLAM3H™ without the need to load the copied Flame preset fully, but just to updated the Render Properties.
- **New**: Now you can create presets files with their LOCK state in the file name even if they do not exist yet on dirve and the LOCK will be active only after you save the first preset in it. (May that be from the CP or OUT tabs)
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.30b indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.30b)  ##

#### FLAM3H™ ####

- **Fix**: Removed os.path.getsize() and used os.path.exists() instead so not to cause more checks if the file exist or not.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.30 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.30)  ##

#### FLAM3H™ ####

- **Fix**: Improved output paths checks for the CP and OUT tabs and their messaging system.
- **Fix**: Reduced the amount of messages print to the console.
- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.26 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.26)  ##

#### FLAM3H™ ####

- **Fix**: Fixed wrangle cores: "Reload CVEX" button's tooltips.
- **Fix**: Fixed a missing backslash in the generation of the output paths from the CP and OUT tabs. (introduced in one of the preview updates)
- **Fix**: Fixed issues with loading invalid Palette or Flame files that causes FLAM3H™ to error our or even overwrite an invalid file without consent when Saving out a preset. (introduced in one of the preview updates)
- **Small fixes/improvements as part of an ongoing polishing pass.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.22 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.22)  ##

#### FLAM3H™ ####

- **New**: Created Markdown [readme file](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/src/py/README.md) inside the src/py/ files.
- **New**: Created Markdown [readme file](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/src/cvex/README.md) readme file inside the src/cvex/ files.
- **Fix**: A bit better data formatting on OUT Flame save for FLAM3 compatibility messages and warnings.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.20 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.20)  ##

#### FLAM3H™ ####

- **Fix**: The main IN Load Flame preset definition: def in_to_flam3h(self) -> None: has been splitted into separate functions, each with its own purpose. Much cleaner and easier to move around and update in the future.
- **Fix**: Rewritten: def out_flam3_compatibility_check_and_msg(self) -> bool: for a better data formatting (long overdue) on OUT Flame save for FLAM3 compatibility messages and warnings.
- **Small fixes/improvements as part of an ongoing polishing pass.**

<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.17 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.17)  ##

#### FLAM3H™ ####

- **Fix**: Loading a Flame preset with 0(Zero) iterators was causing an error. It is now fixed (_All Flames have at least 1(one) iterator but just in case_).
- **Fix**: Loading a Flame preset without any Palette data was causing an error. It is now fixed (_All Flames have a Palette XML data, but just in case_).


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.15 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.15)  ##

#### FLAM3H™ ####

- **New**: When in sensor mode and Zero iterators, the viewport sensor logo will switch to a blue version of itself to keep consistent with the logo displayed in the viewport.
- **New**: Added warning for when a valid xaos command string is missing in any of the available iterators (_it is a rare case and it will probably never happen from H20 up_).
- **Fix**: Since the all inactive iterators or all iterators Weights set to Zero cases are now being handled from inside the CVEX code, a new definition has been created (def iterator_vactive_and_update(self) -> None:) that simplify the process of checking and handling those cases.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.10 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.10)  ##

#### FLAM3H™ ####

- **New**: Added a "Special Thanks" section to the About Tab message.
- **New**: Added Fractorium bitbucket repository inside the About Tab's web links.
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.06 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.06)  ##

#### FLAM3H™ ####

- **Fix**: The CP and OUT tabs automated file parameters now should work also with network paths.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.05 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.05)  ##

#### FLAM3H™ ####

- **New**: When loading hip files with FLAM3H™ nodes inside, it will now check their iterator's opacity and if any is 0(Zero) it will turn the Remove Invalid Point(RIP) toggle ON.
- **Fix**: The OUT tab sensor resolutions presets menu is now pre-built.
- **Fix**: Updated: [../src/py/py_flam3_UI_PRM_map.md](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/src/py/py_flam3_UI_PRM_map.md)
- **Small fixes/improvements as part of an ongoing polishing pass.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.00b indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.00b)  ##

#### FLAM3H™ ####

- **Fix**: Fixed an error occurring when resetting the Sensor Viz properties while being in the Sensor Viz mode.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.5.00 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.5.00)  ##

#### FLAM3H™ ####

- **New**: When entering the Sensor Viz mode, FLAM3H™ will now store all viewers data and restore them all on exit to their preview state.
- **New**: Added status bar messages when copy/paste affine values between pre and post affine within the same iterator and/or FF.
- **New**: The preferences xaos and viewport display menus now have a bookmark icon to mark the default option.
- **New**: Added new icon for the FF tab copy/paste FF data.
- **New**: Added new icon for the wrangle-core nodes: Reload CVEX button.
- **New**: Added new icon for the file nodes: Reload Geometry file button.
- **New**: Added new icon for the copy Flame preset render properties inside the IN and OUT tabs.
- **New**: The file: [../src/py/py_flam3_UI_PRM_map.md](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/blob/main/src/py/py_flam3_UI_PRM_map.md) has been converted into a native GitHub markdown file. Nicer to update and review in **GitHub**, **VSCode** and similar.
- **New**: The file: [../icons/README.md](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/tree/main/icons#readme) has been created as a native GitHub markdown file for easy review and find. Nicer to update and review in **GitHub**, **VSCode** and similar.
- **Fix**: Loading a palette preset whitout a valid F3H plaette json file already loaded causes the palette to revert to its default colors. It is now fixed (a regression from one of the preview updates).
- **Fix**: The SYS tab icon reframe viewport will now reframe all available viewers, and not only the current one.
- **Fix**: Fixed an annoying but harmless error status bar message about the sensor bbox node path not being found on creation.
- **Fix**: Updated all python classes doc-strings definitions lists.
- **Fix**: The preferences tab is now a collapsible folder, so the toggle 'display prefs' has been removed as it is no longer needed. Much more elegant now.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.95 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.95)  ##

#### FLAM3H™ ####

- **New**: Added an affine Scale parameter to the PRE and POST affine tabs for iterator and FF (FLAME and FF tabs). This was long overdue.
- **Fix**: When entering the Sensor Viz mode, FLAM3H™ will now check if at least one Viewport is available and if there is more than one, it will handle them all (to be continued...).
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.94 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.94)  ##

#### FLAM3H™ ####

- **New**: When typing an invalid file path inside the CP, IN or OUT presets file parameter, the menu labels will say so.
- **New**: When an existing directory path is present inside the CP or OUT presets file parameter but the file do not exist yet, the menu labels will say so.
- **Fix**: All the presets menus are now forced to be rebuilt here and there to keep them up to date without over-loading them during their generation. As an example, when you load a preset (CP or IN) they will be forced to be rebuilt. When you type in or update the loaded file strings, they will be forced to be rebuilt and from few other places as to make the process transparent and efficient. This make it possible to have the menus pickup manually hand made changes by the user to the already loaded files.
- **Fix**: It happened that over time a loaded valid file became an invalid file path (for some mysterious reasons) so I enforced a file check in all presets menus to force a data re-cache if the loaded file become invalid.
- **Fix**: Improved build of all menus presets.
- **Fix**: When resetting to the default Sierpinski triangle, the SYS tab select iterator mini-menu was not updating. It is now fixed.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.88 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.88)  ##

#### FLAM3H™ ####

- **New**: When there are 0(Zero) iterators, clicking the IN tab load Flame preset icon will now change the focus to the IN tab if not already.
- **Fix**: When a Flame preset only had F3H affine style in the post affine, the reload Flame with F3H affine style toggle inside the IN tab was not working. It is now fixed.
- **Fix**: When a Flame preset only had F3H affine style in the FF(finalXform), the reload Flame with F3H affine style toggle inside the IN tab was not working. It is now fixed.
- **Fix**: Fixed a rare bug that caused Houdini to crash when all active iterator's Weights were set to 0(Zero) after an undo action.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.84 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.84)  ##

#### FLAM3H™ ####

- **Fix**: Faster menus build when prefs tab "iterator menus bookmark icons" toggle is ON.
- **Fix**: Palette ramp parameter now delete its parameter's keyframes when reset or when loading a new palette or flame preset.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.80 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.80)  ##

#### FLAM3H™ ####

- **New**: Added a preferences tab section for the UI options.
- **Fix**: Fixed prefs UI tab staying visible when display prefs was toggled OFF.
- **Fix**: prefs viewport point size parameter now delete its parameter's keyframes when reset.
- **Fix**: Updated menu_copypaste_FF method.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.77 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.77)  ##

#### FLAM3H™ ####

- **Fix**: Added undos support to the SYS tab Select Iterator mini-menu.
- **Fix**: Improved copy/paste iterator menu build.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.75 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.75)  ##

_This update focus is mainly to improve the UI performance_:

#### FLAM3H™ ####

- **New**: The iterator's variation menus are now without dynamic bookmark icons as default and pre built. You can still activate the dynamic bookmark icons in the preference's tab if you desire.
- **New**: When loading a Flame from the clipboard while a valid flame file was already loaded, the selected menu label will now be prefixed with: [CLIPBOARD]
- **Fix**: When using the iterator bookmark icons, it is now a bit faster as it is using a pre built menu static data to start with.
- **Fix**: Faster build of the CP presets menus.
- **Fix**: Faster build of the IN presets menus.
- **Fix**: Faster build of the OUT preset menu.
- **Fix**: Faster build of the Select Iterator mini-menu.
- **Fix**: Faster build of the density presets menu.
- **Fix**: Global density presets now delete its parameter's keyframes when is set from a menu preset or from a reset.
- **Fix**: CP HSV parameter now delete its parameter's keyframes when reset.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.65c indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.65c)  ##

#### FLAM3H™ ####

- **Fix**: Fixed palette HSV not being updated on Flame load if the loaded json preset posses the HSV values different from defaults.
- **Fix**: Removed some duplicate definitions calls to palette_cp(), probably some left over from preview versions.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.65b indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.65b)  ##

_Updated py_flam3 version number_:

#### FLAM3H™ ####

- **New**: Added the ability to SAVE Flame presets using F3H affine style format (uses the Rotation angle parameter without transforming the affine by it first).
- **New**: Added the ability to LOAD Flame presets using F3H affine style format (uses the Rotation angle parameter without transforming the affine by it first).
- **New**: F3H affine style export only when the Rotation parameter is different from Zero.
- **New**: Added flash message with the updated Flame name when switching the OUT tab's option "auto add iter num to Flame name" toggle ON or OFF.
- **New**: Added xform values validity check and corrections on Flame load to possibly avoid errors.
- **New**: Post affine are now being exported only when they are different from their ident values or the Rot angle is different from Zero.
- **New**: When an iterator is Disabled or Zero weight and it is marked for being copied, the copy/paste mini menu section's bookmark icons are now more transparent.
- **New**: When the FF is Disabled and it is marked for being copied, the FF copy/paste mini menu section's bookmark icons are now more transparent.
- **New**: When an iterator shader's opacity is 0(Zero), the SYS iterator selection mini-menu labels will have a: [ZERO opacity] text added after the menu label number/count.
- **Fix**: If something goes wrong while loading a CP palette preset it will now set only one RED color key and not error out anymore.
- **Fix**: If something goes wrong while loading a CP palette preset it will fire a proper error message.
- **Fix**: smaller bug fixes.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.48 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.48)  ##

#### FLAM3H™ ####

- **Fix**: When deleting a FLAM3H™ node with its FF marked for being copied, it willl now clear that data and ask to mark the FF again instead of warning you about the node being deleted.
- **Fix**: When deleting a FLAM3H™ node with its FF marked for being copied, it will now print to the status bar and fire a flash message as well.
- **Fix**: Wrong tooltip for the youtube video tutorial web link.
- **Fix**: improved the open web browser mechanism.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.44 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.44)  ##

#### FLAM3H™ ####

- **New**: Added new bookmark icon for the copy/paste delete case info message.
- **New**: Added Youtube video tutorials web link button to the about tab.
- **New**: Added new high tier menu entrie icon.
- **Fix**: Revisited some tooltips inside the About tab web links section.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.38 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.38)  ##

#### FLAM3H™ ####

- **Fix**: When selecting an iterator using the SYS tab Select Iterator mini-menu, if it was a floating pane was erroring out.
- **Fix**: When selecting an iterator using the SYS tab Select Iterator mini-menu, if it was a Network Editor's Parameter Dialog was erroring out.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.35 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.35)  ##

#### FLAM3H™ ####

- **New**: The IN Preset render properties can now be copied also in sections: SENSOR and RENDER.
- **Fix**: Fixed a rare bug due to loading a Flame preset with Zero weights iterators, causing Houdini to crash.
- **Fix**: Revisited some status bar messages priority.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.31 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.31)  ##

#### FLAM3H™ ####

- **Updated HDA documentation and About tab -> web links section.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.30 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.30)  ##

_More small things:_

#### FLAM3H™ ####

- **Fix**: When selecting an iterator from the mini-menu Select Iterator parameter, the flash message will now include also if the selected iterator to focus on is Marked for being copied.
- **Fix**: When the CP, IN and OUT files are empty or invalid the menu bookmark icon will now be more transparent to signal the absence of data, much more elegant.
- **Fix**: More readable flash messages when an iterator is Marked for being copied.
- **Fix**: When loading a Flame from the clipboard, the confirmation status bar message was not removing the iterations number baked into the preset name. It is now fixed.
- **Fix**: 
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.23 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.23)  ##

#### FLAM3H™ ####

- **Fix**: When marking an iterator for being copied, that data was destroyed once the user created a new FLAM3H™ node right after. It is now fixed.
- **Fix**: Updated def flam3h_paste_reset_hou_session_data(self) -> None:
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.15 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.15)  ##

#### FLAM3H™ ####

- **Fix**: Added OUT_PALETTE_256_PLUS to: def reset_OUT_options(self) -> None:
- **Fix**: OUT_USE_FRACTORIUM_PRM_NAMES now default to: 1
- **Fix**: Fixed some mixed up messages inside: def reset_CP(self, mode=0) -> None:
- **Fix**: Fixed a status bar message after loading a Flame preset.
- **Fix**: When copy/paste the main section it will not copy the ON/OFF(Enable/Disable) iterator parameter anymore.
- **Fix**: The default value for the OUT tab option's parameter: "use Fractorium parametric prm names" is now ON(Active).
- **Fix**: Removed quotes from the IN tab options parameter's name: "remap 'pre_gaussian_blur'"
- **Fix**: When selecting the focus of an iterator through the SYS mini-menu "Select iterator" the flash message will now print also if it is Disabled.
- **Fix**: Improved some parameter's tooltips.
- **Fix**: Cleaned and improved palette plus([256+]) messages python definition.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.05b indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.05b)  ##

#### FLAM3H™ ####

- **Fix**: Updated documentation with the correct and new bookmark icon when a variation's weight is set to 0.0 ( ZERO ).


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.05 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.05)  ##

#### FLAM3H™ ####

- **New**: New bookmark icon for non active variations.
- **Fix**: When loading a Flame, the Descriptive parameter will now display the Flame name without the iterations number baked into its name string.
- **Fix**: When loading a Flame, the Status bar message will now print the Flame name without the iterations number baked into its name string.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.01 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.01)  ##

#### FLAM3H™ ####

- **Fix**: When copy the OUT preset flame name it will now print the copied name with a flash message or give a warning message in the status bar otherwise.


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.4.00 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.4.00)  ##

#### FLAM3H™ ####

- **New**: The OUT file contents action script button is now a multi-purpose button.
- **New**: You can now copy an existing preset Flame name from the selected OUT file into the Flame name string field. 
- **Fix**: OUT tab option "auto add iter num to Flame name" will remove the iter num from the Flame name when toggled OFF.
- **Fix**: FLAM3H™ node is now created with the "xaos div" preferences option set to: ON.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.96 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.96)  ##

#### FLAM3H™ ####

- **Fix**: When the IN tab's "force iterations on load" toggle was ON, changing the iterations number was not updating the IN tab "iterations on Load" value. It is now fixed.
- **Fix**: Flame preset info "Name" is now just below the "Software" info without an extra empty line as spacer.
- **Fix**: Changed the IN tab's IN infos -> "flame lib file: LOCKED" string to just: "-> LOCKED"
- **Fix**: Fixed an empty extra space inside the generated XML plugin key on Save caused by the way the "pre_blur" variation name was added to the processed list.
- **Fix**: Fixed some wrong python type hints.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.90 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.90)  ##

#### FLAM3H™ ####

- **New**: The CP Palette, IN Flame and OUT Flame preset's menus entries can now be enumerated. It's handy and easier to remember a preset you liked while trying out others.
- **New**: Added a preference's option to turn the presets menus enumeration ON/OFF.
- **New**: Added the option to override the iterations number coming from the Flame preset name.
- **Fix**: Updated list of definition's declarations inside each class's doc string for easy find and search.
- **Fix**: Changing the IN prefs -> "iterations on Load" value was not updating the OUT Flame preset name if any. It is now fixed.
- **Fix**: When turning ON the "force iterations on Load" toggle the OUT Flame preset name if any was not updating. It is now fixed. 
- **Fix**: Fixed issue to undo a copy/paste iterator's section action in H20.5.
- **Fix**: Fixed issue to undo a copy/paste FF's section action in H20.5.
- **Fix**: When truning ON the "auto add iter num to Flame name" toggle the OUT Flame preset name if any was not updating. It is now fixed. 
- **Fix**: Fixed a typo error in the onDeleted python script.
- **Fix**: Fixed few typos in some parameter's tooltip doc string.
- **Fix**: Improved some parameter's tooltips.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.77 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.77)  ##

#### FLAM3H™ ####

- **New**: added a new camera sensor's screenshot examples for the app Fractorium to the documentation.
- **Fix**: improved some parameter's tool tips.
- **Fix**: corrected some python classes @property declaration's names and usage.
- **Fix**: a marked iterator in one of the FLAM3H™ nodes caused an error in the mini-menu Select iterator parameter when reloading the same hip file from a fresh Houdini session. It is fixed now.
- **Fix**: the mini-menu Select Iterator parameter was not able to catch up after multiple undos of marked iterators. It is now fixed.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.70 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.70)  ##

#### FLAM3H™ ####

- **New**: You can now save and load Flames with more than 256 palette colors. An option to enable saving with this spec has been added to the OUT: Options tab.
- **New**: You can now save and load Palette with more than 256 palette colors. An option to enable saving with this spec has been added to the CP: Options tab.
- **New**: When you are adding more than 256 colors keys to the palette either by editing it or by loading a Flame or Palette preset with that many colors, a message in the CP tab UI will show up as: "[256+]"
- **New**: Added info flash message when changing iterator number focus through the SYS tab mini-menu: Select iterator.
- **Fix**: Loading a Palette preset will now automatically set the palette lookup samples to use for if the color kesy are more than 256.
- **Fix**: Kept only the python module: lxml elementTree.
- **Fix**: The IN render preset infos are now split into: CAMERA SENSOR and RENDER SEITTINGS infos to match what's inside the OUT tab Render Properties options.
- **Fix**: fixed few more typos.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.62 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.62)  ##

#### FLAM3H™ ####

- **Fix**: XML key -> "Color Speed" is now always exported on save.
- **Fix**: CP Palette lookup sample menu's "256" entry has now a bookmark icon to identify it as the default value that should be used.
- **Fix**: Turned for loops into proper list comprehension form inside: def paste_from_list(...) and def paste_from_list_affine(...)
- **Fix**: The "flam3 compatibility" toggle inside the Preferences Tab is now hidded and only the one inside the SYS Tab has been kept.
- **Fix**: PRE and POST variation type menu's bookmark icon now use the same icon as the pre_blur to symbolize their type.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.56 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.56)  ##

#### FLAM3H™ ####

- **Fix**: Toggle parameter references are now properly rewired as they got erased in the preview version.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.54 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.54)  ##

#### FLAM3H™ ####

- **Fix**: Fixed the iterator disabled tooltip.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.53 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.53)  ##

#### FLAM3H™ ####

- **New**: When loading a Flame with more variations number than allowed it will now print the one that are in excess and skipped from being loaded.
- **Fix**: Fixed the active iterator and FF buttons sliding one slot when clicked, introduced in the preview version.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.50 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.50)  ##

#### FLAM3H™ ####

- **New**: Added a button in each affine's tab to copy and paste from/to the pre or post affine values in the same iterator.
- **New**: Added a button in each FF affine's tab to copy and paste from/to the FF pre or FF post affine values.
- **Fix**: Updated the about box FLAM3H™ website's icon to match the one used in the website homepage.
- **Fix**: The iterator active buttons have been swapped with a geometry data prm's action button to save one parameter.
- **Fix**: Fixed a few typo in some of the UI folder names.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.45 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.45)  ##

#### FLAM3H™ ####

- **Fix**: When using the mini-menu in the SYS tab to quickly change focus to a desired iterator multi-parameter tab number, it will now bring you back to the FLAME Tab if the focus were somewhere else.
- **Fix**: version number in the HDA about tab is now correct.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.44 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.44)  ##

#### FLAM3H™ ####

- **New**: Added a mini-menu in the SYS tab to quickly change focus to a desired multi-parameter tab number.
- **New**: the SYS Tag size menu is now turned into a mini-menu to save a bit of space.
- **Fix**: When "use iter on Load" value is greater than the global iteration value it wont force a re-cook when switched ON.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.40 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.40)  ##

#### FLAM3H™ ####

- **New**: Added reset action script button the the preferences tab viewport particle size parameter.
- **New**: Flash messages are now printed into multiple network editors instead of only inside the main one.
- **Fix**: The about FLAM3H™ tab is now set to be initially open instead of closed/collapsed.
- **Python code cleanup.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.37 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.37)  ##

#### FLAM3H™ ####

- **New**: Added option inside the CP tab to keep the HSV values untouched after loading a palette preset.
- **Fix**: When saving a Flame out with "use Fractorium paramtetric prm names" option ON the exported ColorSpeed value was wrong resulting in different colors when loaded inside Fractorium. It is now fixed.
- **Python code cleanup.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.35 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.35)  ##

#### FLAM3H™ ####

- **Fix**: When in camera sensor mode, the camera cull option will now be turned off.
- **Fix**: When loading a flame file without the expected root tag, it would not show the proper Flame name in the IN menu presets label list. It is now fixed.
- **Python code cleanup.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.33 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.33)  ##

#### FLAM3H™ ####

- **New**: Camera sensor icons now changes when the update sensor option is either ON or OFF. It change in the UI and in the viewport too.
- **New**: Added higher tier bookmark icon to the CP lookup samples menu entries.
- **New**: Added the option to reset an iterator to its default values.
- **New**: Added the option to reset an FF iterator to its default values.
- **New**: New FF iterator disabled icon.
- **Fix**: When using the IN remap pre_gaussian_blur action button while a flame preset from the clipboard was already loaded, the status bar msg was printing alos the bookmark icon path. it is now fixed.
- **Fix**: When loading a json file that is not a FLAM3H™ valid palette file, it will now prevent you to save a palette so to not override its content
- **Fix**: When create a new palette file, saving a palette was not updating the menu entries, it is now fixed.
- **Fix**: Cleaned up CP tab.
- **Python code cleanup.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.20 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.20)  ##

#### FLAM3H™ ####

- **New**: All of the variations that Fractorium lacks will now be classified as: "Unknown" during Flame load and listed inside the Flame preset's stats/info tab. Note that this will scan the Flame XML key's "plugins" and not through the available xforms.
- **New**: Added info icon to the IN Tab -> IN Info folder's header. (purely cosmetic)
- **Fix**: When loading a flame or a palette file and then saving the hip file somewhere else, Houdini would add the $HIP variable at the beginning of the filepath, causing the same file path to become invalid and throwing an error. It is now fixed.
- **Fix**: Fixed a case where the flame's plugins key could be populated with an empty var name string resulting in an error during flame's load.
- **Fix**: Moved variable cast PFF (GEM.PFF) inside the FF section where it belong inside: "TheFractalFlameAlgorithm.vfl" .
- **Fix**: Improved all the reset's pre_affine methods as they now use dictionaries instead.
- **Fix**: Fixed IN Tab render properties folder's heading typo.
- **Fix**: Variation name "linear3d" is now automatically re-mapped into "linear".
- **Python code cleanup.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.3.07 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.3.07)  ##

#### FLAM3H™ ####

- **New**: Sensor bbox node is now compiled as a native CVEX node.
- **New**: About Tab folders title headers now have an icon to start with (purely cosmetic).
- **New**: When no flame file is loaded and we load a flame from the clipboard, the menu labe will now say: "Clipboard".
- **New**: New IN preset menu label bookmark icon when a flame from the clipboard is loaded.
- **New**: New SYS HDA documentation icon. It now uses the blue star as it stand for: "help/informations/tips".
- **New**: Added the blue star icon to the copy/paste info menu label messages as it stand for: "help/informations/tips".
- **New**: New parameter's option icon.
- **New**: New parameter's kwargs options icon.
- **New**: New Pre_blur bookmark icon when its value is above 0.
- **New**: New Pre_blur bookmark icon when its value is above 1.
- **New**: You can now paste the entire iterator also from the copy/paste mini menu, CTRL+LMB on the icon is also still available.
- **New**: You can now paste the entire FF also from the copy/paste mini menu, CTRL+LMB on the icon is also still available.
- **Fix**: Loading an invalid flame file from the SHIFT + LMB file dialog while a valid flame file was already loaded caused to invalidate it. It is now fixed.
- **Fix**: Updated Iterator's active icon. It has a nicer contrast now.
- **Fix**: Fixed a bug that prevented loading flames from the clipboard if a valid flame file wasnt loaded already. (introduced in some of the preview updates)
- **Fix**: The TFFAsensor CVEX node is now independent and do not need a transform node anymore to complete the sensor orientation.
- **Fix**: The reframe viewport bounding box is now compiled as a native CVEX node.
- **Fix**: When creating a new FLAM3H™ node while something else has the displayflag ON, it wont send a load default message to the flash message anymore.
- **Fix**: Instead of importing the whole Numpy module, FLAM3H™ is now importing only the needed methods.
- **Fix**: Better copy/paste menu labels messages format.
- **Fix**: Improved action buttons tooltips.
- **Fix**: Improved sensor's bbox build method.
- **Fix**: Default palette ramps values are now embedded into their own Class's @staticmethods.
- **Fix**: Copy/paste the same iterator/FF section after an Undo was not working. It is now fixed.
- **Fix**: The SYS IN presets menu parameter was trying to load a flame preset when selecting the "Empty" menu label. It is now fixed.
- **Fix**: All the copy/paste menu label's messages now ends their sentences with a dot(".").
- **Fix**: Improved flash messages on flame save.
- **Fix**: Missing FF PRE variations were searched and compared against the POST dictionary instead of the PRE dictionary. It is now fixed.
- **Fix**: Revisited some general messages and its frequency.
- **Fix**: More targeted messages on flame load when not a valid flame file or preset.
- **Fix**: Check for Chaotica flame presets on flame load (from SHIFT + LMB file dialog as well ) and on load from the clipboard too.
- **Python code cleanup.**
- **Updated HDA documentation.**

#### FLAM3H™USD v0.2.10 - Prototype ####

- **New**: The HDA node has a new icon that make more sense and in line with the FLAM3H™ HDA icons library.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.2.75 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.2.75)  ##

#### FLAM3H™ ####

- **New**: Camera sensor infos are now turned into their own CVEX native node, much cleaner.
- **New**: Camera sensor TAG logos transformations are now turned into their own CVEX native nodes. 
- **New**: A new and very small class: _xml() has been added dedicated to compute menu entries for the IN presets menu parameters quicker.
- **New**: New FF Enabled state icon.
- **New**: The density mini menu entrie labels from 500k to 1 Billion now have a red star bookmark icon to signal the higher band of those values. 
- **Fix**: FF variation disabled state bookmark icon now matches the one used inside the iterator's variations as it is more readable.
- **Fix**: The IN and SYS Tab menus IN presets parameters are now a bit more lightweight to compute and populate based on the loaded XML file.
- **Fix**: The CP and SYS Tab menus CP presets parameters are now a bit more lightweight to compute and populate based on the loaded JSON file.
- **Fix**: The CP Tab is now at its default values since the start.
- **Fix**: When in camera sensor viz mode the RIP option will now be disabled as it is not needed and wont affect anything turning it ON or OFF.
- **Fix**: the flame private definition __get_name() in class: _xml_tree() is now a public def: get_name() and run directly from its parent class: _xml_tree()
- **Fix**: FF pre and post Affine X,Y not being reset on SHIFT + LMB. It is now fixed.
- **Fix**: Auto set xaos now use a SET and GET definition for each of its different data types, making it a little faster.
- **Fix**: Added better tooltips to some of the parameters that were left out from preview revisions.
- **Fix**: When in ZERO iterator count mode, the SYS Diabled star icon is more transparent, making it look more cleaner.
- **Improved Python code.**
- **Updated HDA documentation.**

### FLAM3H™ USD ###
- **Fix**: improved a the python code of this basic HDA for quickly rendering FLAM3H™ Flames in Solaris.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.2.60 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.2.60)  ##

- **New**: Added check for chaotica XML style files, wich are not supported but now it wont error out if the user try to load them anyway.
- **New**: Added few more flash messages for IN/OUT flame actions and few others.
- **New**: Added RIP option to the viewport TAG.
- **New**: New iterator's active icon.
- **New**: New pre_blur's bookmark icon.
- **New**: New Reframe viewport flame icons.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.2.55 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.2.55)  ##

#### FLAM3H™ ####

- **New**: Added flash messages. Those are really nice, especially when marking/unmarking iterators or FF for being copied. You can disable them from the preferences tab otions.
- **New**: New IN and OUT menu presets bookmark icons.
- **Fix**: Fixed bookmark icon for the CP menu label selected Palette preset when not loaded.
- **Fix**: Fixed bookmark icon for the IN menu label selected Flame preset when not loaded.
- **Fix**: Python Tag Icons path gloabal variable for the IN Flame loaded preset is now pointing to the correct one.
- **Fix**: IN copy render properties icon when a flame has been loaded from the clipboard is now pointing to the correct one.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.2.50 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.2.50)  ##

#### FLAM3H™ ####

- **New**: The selected variation name in each of their menu parameter now posses a bookmark icon next to its label to display its state based on its weight.
- **New**: The IN presets menu parameter now posses a bookmark icon next to the currently selected flame preset label. The bookmark icon will change once the flame preset is being loaded.
- **New**: The CP presets menu parameter now posses a bookmark icon next to the currently selected palette preset label. The bookmark icon will change once the palette preset is being loaded.
- **New**: The iterator and FF copy/paste mini menu labels now have an icon.
- **New**: When copy/paste iterator or FF data between different FLAM3H™ nodes the menu labels now show the source FLAM3H™ node parent name.
- **New**: Added a visual feedback to recognize if the user made any modification to the currently loaded palette preset and if so the bookmark icon will change.
- **New**: The SYS CP preset icon and the CP Tab preset icon are now multipurpose and change their icon based on their state.
- **Fix**: When loading a hip file with a FLAM3H™ node in Camera Sesnor mode and its display flag ON, it will restore the proper Camera Sensor viewport on load. However seem to silently fail on Houdini versions prior to H20.0.590.
- **Fix**: When loading a palette preset from the clipboard, the SYS CP menu presets was reverting back to a value of 0 instead of keeping the last loaded preset index. It is fixed now.
- **Fix**: When in camera sensor mode, clicking frame sensor view SYS tab icon was not properly restoring the front viewport type if needed. It is fixed now.
- **Fix**: Fixed SYS CP menu preset OFF state not being updated on hip file load.
- **Fix**: When cloning a FLAM3H™ node with Camera Sensor mode ON, the new node will now be created with the mode OFF.
- **Fix**: Improved CP palette preset name string checking.
- **Fix**: Improved some tooltip and better formatted their text.
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.2.37 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.2.37)  ##

#### FLAM3H™ ####

- **New**: New palette lookup method. When using up to 256 color palette keys it is many times faster in sampling it.
- **New**: Added F3C toggle option to the SYS tab.
- **New**: Added a palette lookup samples parameter to sample the palette using different sample's count. The default for a typical fractal flame is always 256.
- **New**: Added palette lookup samples XML key to the python XML code so that it get saved with the flame preset and loaded back.
- **New**: New HDA documentation banner image.
- **Fix**: Fixed a regression that made appending new palette presets to the same file not working.
- **Fix**: Fixed filepath variables not being expanded when loading a flame or palette file from the SHIFT + Click dialog window resulting in a silent failed load.
- **Fix**: SYS Tab RIP option has a new icon for its enable state.
- **Fix**: When Motion Blur was ON, the alpha value could have exeeded the value of 1. It is now clamped.
- **Fix**: IN Flame preset stats info: "Variation used" are now capitalized.
- **Fix**: IN Flame preset stats info: "Missing variations" are now capitalized.
- **Fix**: Improved SYS tab icons tooltips.
- **Fix**: Small cosmetic touches here and there.
- **Improved Python code.**
- **Updated HDA documentation.**


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.2.25 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.2.25)  ##

#### FLAM3H™ ####

- **New**: New UX multipurpose icons ( best with a 4k display and the Houdini's Global UI scale set to: 1.75 or higher ).
- **New**: You can now SHIFT + LMB to the SYS IN_LOAD Flame icon to open a file dialog to choose a flame file to load.
- **New**: You can now SHIFT + LMB to the SYS CP_LOAD Palette icon to open a file dialog to choose a palette json file to load.
- **New**: You can now copy/paste a color palette into and from the clipboard.
- **New**: Iterator's active toggle is now a multipurpose icon.
- **New**: FF's has now a multipurpose icon for the active toggle.
- **New**: When in camera sensor mode the SYS camera framing icon is now using the sensor framing data.
- **New**: Under H20, the preference's Dark toggle option can now recognize the new background theme color: DarkGrey.
- **New**: New SYS Doc icon.
- **Fix**: The OUT SYS menu preset is now updated accordinlgy with the OUT menu preset.
- **Fix**: The IN SYS menu presets are now updated accordingly with the IN menu presets.
- **Fix**: When the sum of the color palette's HSV values was equal to 3 was considerade a default value even tho it could have been: { 0.9, 1.0, 1.1 } . This is now fixed.
- **Fix**: Preference's option CVEX precision has been hidden as the 64bit cvex mode is slow and almost never needed.
- **Fix**: About plugins variation's names are now capitalized and grouped by each 5, with a comma added at then of each line for correctness.
- **Improved Python code.**
- **Updated HDA documentation.** 

<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>

</details>

<details>
<summary>
<img src="./icons/iconSVGR.svg" width="64" height="40" style="vertical-align: middle;">
<h1 style="display: inline;">2023 Releases</h1>
</summary>

<br>
<br>

## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.1.90 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.1.90)  ##

#### FLAM3H™ ####

- **New**: In load option "remap pre_gaussian_blur" now has a multi-functional action button to automatically set its toggle and reload the flame preset.
- **New**: In load option "remap pre_gaussian_blur" now capable to function also when re-loading a flame from the clipboard.
- **New**: In load option "copy render properties on Load" now has an action button to automatically set its toggle and reload the flame preset.
- **New**: Added SYS Tab icon to re-frame your viewport to a close to zero world frame of your flame. This is being added because it occasionally happens that the camera viewport frames the current Flame really small due to some of its points ending up being really far away from the zero world position.
- **Fix**: FF pre_gaussin_blur variation was not being properly loaded from a flame file, it is fixed now.
- **Fix**: FinalXform XML key "name" is now properly written as first to match the iterator's key order.
- **Fix**: Menu copy paste entries now omit the prefix "iter" to make it cleaner to read.
- **Fix**: Flame render properties "Size" is now renamed to "Resolution".
- **Improved Python code.**
- **Updated HDA documentation.** 


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.1.80 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.1.80)  ##

#### FLAM3H™ ####

- **New**: The viewport TAG infos now display if a flame is using the preference's option flam3 compatibility (F3C) toggle.
- **New**: If a negative value or a non digit character is left inside the xaos string ( ex: after an Undo action ), FLAM3H™ will rise appropriate warnings.
- **Fix**: All the FLAM3H™ custom UI parameter's data is now properly grouped into their own preference's tab folder.
- **Fix**: Negative xaos values are not allowed anymore. If a negative xaos value is entered, FLAM3H™ will reset it to a value of 1.0.
- **Fix**: the viewport TAG infos now use the incoming SYS array attribute to determine the active FLAM3H™ options.
- **Improved Python code.**: Camera sensor viz mode methods and its boundig box data now rely only on the data node name.
- **Improved Python code.**: Python type hints and its houdini node class types are now properly casted.
- **Improved Python code.**: numpy arrays are now directly converted into lists. 
- **Updated HDA documentation.** 


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.1.70 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.1.70)  ##

#### FLAM3H™ ####

- **New**: When entering the Camera Sensor viz mode, FLAM3H™ will now guarantee there will only be one Camera sensor viz mode active at any given time. This is to prevent concurrent stashed cameras to be restored and saved at the same time causing a jump in the current viewport.
- **Fix**: All the Houdini's status bar message are now execute if the Houdini's UI is available.
- **Fix**: All the display message windows are now displayed if the Houdini's UI is available.
- **Fix**: Removed tkinter import module and used legacy hou.ui module clipboard methods instead.
- **Fix**: Reset OUT render properties button now reset the quality parameter properly on SHIFT + LMB.
- **Fix**: Better tooltips text formatting where is possible. ( Action Button tooltips do not support formatting style chars )
- **Improved Python code.**: for 32bit or 64bit mode checks and other small improvements.
- **Updated HDA documentation.** 


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.1.62 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.1.62)  ##

#### FLAM3H™ ####

- **New**: Added an OUT save option to save a flame using variation parameter's names that Fractorium uses. This is only useful if you use Mobius or Oscilloscope ( oscope ) parametric variations and want to load the flame inside Fractorium as it uses diferent paramtric paramter's names for these.
- **New**: Added Sensor viz update toggle. ON by default. Every change to the sensor parameters will update the sensor viewport viz. Turn this OFF to disable any sensor viewport's updates.
- **Fix**: Copy/save a flame to the clipboard is now omitting the "flames" root tag. This now make it possible to paste the flame also inside Chaotica. Fractorium and Apophysis were just fine before but to conform more with the rest.
- **Fix**: When loading the default Sierpinsky triangle preset, if a valid palette json file was already loaded and it was a locked file lib the palette msg will not clear anylonger.
- **Fix**: When loading a flame from the clipboard, the status bar message will now print the correct flame preset name.
- **Fix**: Parameter's menu presets now uses their own python method instead of one for all. This should help a tiny bit in speeding up the UI.
- **Updated HDA documentation.** 


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.1.55 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.1.55)  ##

#### FLAM3H™ ####

- **New**: Ability to copy/paste flames from/to the clipboard. This is great when exchanging flames between different third-party application, FLAM3H™ and vice-versa.
- **New**: When loading a flame from the clipboard, its render properties will be automatically copied into the OUT tab render properties. This is done so not to loose those properties in case we copy another flame into the clipboard right after.
- **New**: Now you can load flame files without a valid _flames_ root tag as when you copy them to the clipboard from Apophysis or Fractorium.
- **New**: Added copy IN flame preset render properties button also to the OUT render properties tab as it is handy to also have it there.
- **Fix**: Loading flame files is now a bit faster.
- **Fix**: FLAM3H™ is now smarter about what's the content of the *.flame file you load is and will perform additional validity checks to be a bit more robust so to speak.
- **Fix**: Tag size presets are now working for the error messages too.
- **Fix**: OUT save option's tab is now of type: collapsible.
- **Fix**: The OUT Camera sensor Brightness, Scale and Rotate values are now properly cast as float instead of int.
- **Fix**: When the OUT sensor mode is ON, copying the IN flame preset render properties into the OUT render properties will now reset the camera sensor framing within the Houdini's current viewport.
- **Fix**: Updated HDA documentation to include the new features.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.1.45 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.1.45)  ##

#### FLAM3H™ ####

- **New**: Recompiled everything using the latest H20.x vcc compiler. I could not spot any differences but for peace of mind.
- **New**: When in OUT Camera sensor mode, the SYS tab Tag icon will now turn red to allow to exit the mode also when inside a different tab other than the OUT tab.
- **New**: Added FLAM3H™ info messages to the Camera sensor mode: Zero iterators message and Xaos crossing the number of iterators allowed message.
- **New**: Added check for first node instance creation for the CVEX 64bit compile version.
- **New**: the HDA node now live inside its own tab menu call: FLAM3H.
- **Fix**: When in OUT Camera sensor mode, turning "edit render properties" toggle OFF will now properly restore the viewport you had prior to entering the Camera sensor mode.
- **Fix**: The OUT Camera sensor parameters are now capable to be set with values higher than their defaults limits.
- **Fix**: Fixed a bug that caused the copy/paste iterator and FF menus to display a deleted marked node message when loading a new hipe file.
- **Fix**: Improved Global density and OUT sensor resolution menu parameters pyhton methods.
- **Fix**: Improved FLAM3H™ on creation 32bit or 64bit CVEX compile checking methods.
- **Fix**: Fixed a bug that prevented to copy/paste an iterator's Weight and Active toggle value before copying something else first.
- **Fix**: Updated documentation and its vcc compiler version tag number.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.1.33 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.1.33)  ##

#### FLAM3H™ ####

- **New**: Tested and working on the latest version of Houdini: H20
- **New**: New OUT Tab Render properties Camera sensor viz. All the render settings required by third-party programs such as Apophysis and Fractorium are stored together with the fractal flames when they are saved out from FLAM3H. A portion of the render parameters deal with the camera and how the fractal flame you just saved is framed. The FLAM3H™ camera sensor will precisely display the image framing.
- **New**: New copy/paste iterators and FF methods. It now also use FLAM3H™ node user data to better keep track of the marking actions.
- **New**: Added visual node's note when marking iterators and FF. This seemed like a simple feature to add but ended up requiring to add/change a big portion of the code.
- **New**: The Out Render properties tab has been split into two tabs: "_OUT Camera sensor_" and "_OUT Render settings_".
- **New**: The OUT Render properties reset button is now a muti-funtional button to reset different sections of the OUT Render properties.
- **New**: Affine values can now be reset in full, or only the different components using a combination of SHIFT, CTRL, ALT keys when clicking the reset button icon.
- **New**: Added SYS Tab viewport tag button icon that change based of the Tag being ON or OFF.
- **New**: Renamed FLAM3H™ hou.session data. Now this data have more proper names. If you are sourcing this new HDA version from an already running Houdini session, it may require you to restart Houdini fresh before or it may cause some clashes.
- **Fix**: Fixed a bug that caused to mess up some of the hou.session data needed for the copy/paste iterators methods when marking an iterator and then loading a flame file right after.
- **Fix**: Updated and improved documentation.
- **Fix**: Improved python code.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.1.23 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.1.23)  ##

#### FLAM3H™ ####

- **New**: Xaos command string now allow you to type a number and the xaos will be generated with all weights set to that number.
- **Fix**: In some cases, deleting the very last iterator could messup the FLAM3H™ multiparameter index data.
- **Fix**: Fixed an error message when saving flames out even tho they were correctly saved.
- **Fix**: Small python code improvements.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.1.22 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.1.22)  ##

_This update improves upon nearly everything, focusing mostly on the  workflow and user experience that was already in place. For example the method for the copy/paste iterator's data has been completely rebuilt to integrate with the Xaos method. Now that Xaos is completely automated, they employ their own techniques to handle Undo's actions. Additionally, it addresses a tonne of minor issues that were overlooked in preview releases._

#### FLAM3H™ ####

- **New**: Added F3C preference option ( flam3 compatibility ) to the XML ( IN/OUT ).
- **New**: Added RIP sys option ( Remove Invalid Points ) to the XML ( IN/OUT ).
- **New**: Palette are now saved with their HSV values if used.
- **New**: If you type a non numeric character in any of the xaos string weights, FLAM3H™ will Undo to what you had before instead of resetting all weights to a value of 1.0.
- **New**: Now is possible to swap the order of an iterator PRE variations or the order of the FF POST variations with one click.
- **New**: All Flame presets lib files now use the HSV values on load to be more vibrant in the viewport without modifying their original palette. Use the new Flame library presets files shipped with this release.
- **New**: If an OUT Flame name has been given, loading a new flame preset will update the Flame name iteration number string on Load if “_auto add iter num to Flame name_” option is ON.
- **New**: FLAM3H™ will now prevent you to deactivate all iterators. It will always keep the last one Active if it come to that. Houdini was crashing when all iterators were being deactivated.
- **New**: FLAM3H™ will now prevent you to set all iterators Weights to Zero. It will always keep the last iterator weight above Zero if it come to that. Houdini was crashing when all iterator’s weights were set to Zero.
- **New**: Added CVEX node compile status bar messages on first time node creation.
- **New**: Added FLAM3H™ documentation icon to the SYS tab.
- **New**: FLAM3H™ now print to the Houdini’s status bar instead of the console for most of its messages. Much more elegant.
- **New**: When iterators count is Zero the SYS Palette and SYS OUT icons will dim down.
- **New**: Added About Tab to the documentation topics.
- **New**: Added list of parametric variations and their parameter's names relative to their Houdini parameters to the OTL documentation for reference.
- **New**: "PALETTE JSON file load" is now a bit smarter about what JSON file you load in, and it check if it is a valid FLAM3H™ palette file. Due to this, preview palette libraries wont work anymore, sorry. Use the new palette libraries shipped with this release or rename the old json file presets keys yourself according to the new format.
- **New**: FLAM3H™ is a bit smarter when you create its node, automatically configuring its viewport display settings based on other FLAM3H™ node's settings already in the scene.
- **New**: Fixed a rare bug that prevented to properly add the iteration number string to the Flame name when "auto add iter num to Flame name" OUT Tab's option was ON.
- **New**: Now "auto set xaos" is handling and updating the copy/paste iterator's data as well. Becasue of this, it became the only available mode ( you can not turn it OFF anymore as there are no longer need to do it. The toggle has been hidden from the UI.)
- **New**: Added new icons.
- **Fix**: Improved COPY/PASTE iterator's data methods, its debug messages and fixed some bugs. Now the marked iterator is tracked down until its deletion if it come to that. A custom Undo mechanism has been implemented so to never really loose track of the marked iterator.
- **Fix**: Improved COPY/PASTE FF's data method, its debug messages and fixed some bugs. A custom Undo mechanism has been implemented so to never really loose track of the marked FF.
- **Fix**: Improved flam3 compatibility warning messages on flame OUT. Now it print out the affected iterator’s numbers and the name of the variations that are duplicates.
- **Fix**: Removed CP option “reset HSV on Load” as not needed anymore.
- **Fix**: Loading a Flame preset will now always set the “auto set xaos” preference option ON.
- **Fix**: IN load stats info name field is not all capital anymore but spelled correctly.
- **Fix**: Fixed extra empty line in the Locked lib file message for CP and OUT presets.
- **Fix**: Fixed IN preset infos Tab showing up when a non flame file was loaded.
- **Fix**: When iterators count is Zero the SYS IN and IN flame presets menu parameters will now display a more appropriate message.
- **Fix**: UI sub tabs names now use their parent tab’s name as a prefix.
- **Fix**: SYS tab icons are now properly left aligned in Houdini 19.5 too.
- **Fix**: Wrangle core nodes "Reload CVEX" button is now properly wired, and it work.
- **Fix**: Updated OTL documentation.
- **Fix**: Improved and finally better organized python code ( long overdue and still in a wip state ).
- **Fix**: Added doc strings to almost all python definitions.



<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.0.28 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.0.28)  ##

_Will update once H20 release._ 

#### FLAM3H™ ####

- **New**: Updated documentation.
- **New**: Added documentation sub topics. Much more clear and easier to find what you are looking for.
- **New**: Re written most of the documentation in a much more clear and elegant form.
- **New**: Added a new node icon to reflect the new logo design.
- **New**: Included a very first release of FLAM3H™USD OTL. A simple **lop** node to make it easier to render FLAM3H™ fractal flames in Solaris for previews. It offers the very fundamental functionalities to setup your fractal flame point cloud to start rendering with Karma within a few clicks.
- **New**: Added a houdini desktop config file. This is the Houdini UI layout that worked best while doing fractal art with FLAM3H.
- **Fix**: Python: FLAM3H™ xaos history data is now protected so to speak.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.0.25 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.0.25)  ##

#### FLAM3H™ ####

- **New**: FLAM3H™ OTL documentation: Added a much, much more comprehensive documentation.
- **New**: FLAM3H™ OTL documentation: Added new banner image.
- **New**: FLAM3H™ OTL documentation: Added new help card icon.
- **New**: FLAM3H™ OTL documentation: Added "intro" section.
- **New**: FLAM3H™ OTL documentation: Added "rendering tips" section.
- **New**: FLAM3H™ OTL documentation: Added "cvex how to" section.
- **New**: FLAM3H™ OTL documentation: Added "author" section.
- **New**: FLAM3H™ OTL documentation: Added a new colored Xaos paths diagram/image.
- **New**: FLAM3H™ OTL documentation: Added weblinks to an handful of Apophysis tutorials to follow as a starter.
- **New**: FLAM3H™ node: Added "Reload Cvex" icon button to each wrangleCore node.
- **New**: FLAM3H™ Github: Added "icons" folder to the Github repository.
- **New**: FLAM3H™ Github: Added updated images to the main README.md file/page.

- **Fix**: FLAM3H™ OTL documentation: Fixed some typos.
- **Fix**: FLAM3H™ XML custom data: Motion blur shutter time value now export properly into the XML.
- **Fix**: FLAM3H™ XML custom data: Improved "flam3h motion blur" XML key's names.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.0.23 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.0.23)  ##

#### FLAM3H™ ####

- **New**: Added "auto set xaos" preference option. ( ON by default ). Now Xaos is automatically set and taken care of by the tool. This was the the very last feature so to speak in my bucket list.
- **New**: The viewport Tag icon will now turn to a red when "auto set xaos" preferences option is OFF.
- **New**: Added "auto space xaos weights" option to make the xaos string more readable. ( OFF by default )
- **New**: Added "auto add iter num" to Flame preset name inside the OUT Tab.
- **New**: When "auto add iter num" is ON, changing the iterations number will updated the Flame name string if any.
- **New**: FLAM3 for Houdini now export the ramp HSV values into the XML and set them on load if it find them. This is useful because when saving out Flames their ramp's colors will be clamped, defeating the whole purpose of increasing the Value in HS"V" to achieve high dynamic ranges in your render when you load the saved Flame back in.
- **New**: FLAM3 for Houdini now export Motion Blur settings into the XML and set them on load. This do not make much sense since you can not export animation data into the XML at the moment, but maybe handy to have for the future.
- **New**: Added Button to reset density to its default.
- **Fix**: when switching between xaos modes with "auto set xaos" ON, there were some wrong shuffling of xaos weights due to the use of "conservative xaos" during conversions.
- **Fix**: when switching between xaos modes with "auto set xaos" ON, the xaos history wasnt being updated accordingly.
- **Fix**: the iterator's xaos string parameter has been renamed from: "varnote_#" to: "xaos_#" ( long overdue ). This will force old scenes to reset their xaos to a default values value of 1, sorry! You can save out your Flames first into a flame file library before upgrading to this verion.
- **Fix**: improved auto correction of output paths.
- **Fix**: IN Tab "use iterations on load" is a bit smarter.
- **Fix**: when iterators count is ZERO, the SYS OUT flame mini menu will show the proper message.
- **Fix**: when iterators count is ZERO, you wont be able to save out to a flame file from the SYS OUT flame icon.
- **Fix**: when iterators count is ZERO, trying to load a palette from the SYS load palette icon wont error anymore.
- **Fix**: pyhton code cleanup and improvements.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.0.15 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.0.15)  ##

#### FLAM3H™ ####

- **New**: added density presets.
- **New**: added CP palette file presets menu to the SYS Tab.
- **New**: added IN flame file presets menu to the SYS Tab.
- **New**: added OUT flame file contents menu to the SYS Tab.
- **New**: added auto correction of the output paths you enter in the CP and OUT Tabs. It will happen on the fly as soon as you hit enter.
- **New**: updated OTL documentation with new parameters/menus entries and additional helpful informations.
- **New**: OTL documentation now have a proper section's agenda at the very top for quick access to informations. ( in progress )
- **Fix**: pre_blur and mobius in the same iterator causing a mismatch of value when loading a flame.
- **Fix**: Mismatch of variations when loading flames in some cases.
- **Fix**: Saving out a palette to a filepath not existing yet was erroring out. 
- **Fix**: Post affine checkboxes now uses the header_toggle builtin tag, much more cleaner.
- **Fix**: When iterator's count is ZERO the density value will now reset back to default (500k).
- **Fix**: When iterator's count is ZERO, the node descriptive message will now clear up.
- **Fix**: When selecting a non valid file location in the IN flame file parameter the infos and IN render properties Tabs will now hide.
- **Fix**: Loading an hip file with a FLAM3H™ node in it with a JSON, IN or OUT file path no longer valid will now properly hide unnecessary Tabs and print out messages accordingly.
- **Fix**: Palette and IN presets now kept when loading back a hip file with those menus set.
- **Fix**: Force update about tab on load to pick up changes made on the moment.
- **Fix**: Little IN Tab UI redesign.
- **Fix**: Little python code improvements.
- **Fix**: The IN Tab parameter option "Use Fractorium color speed" has been hidden.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v1.0.00 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v1.0.0)  ##

#### FLAM3H™ ####

- **New**: ability to save in a flame file format.
- **New**: render properties settings on flame save to control the renderer of the saved flame file inside an host application ( Fractorium ideal, Apophysis as well. ).
- **New**: render properties copy/paste from the IN flame file to the OUT flame file.
- **New**: auto correction of filename for palette and flame file on save.
- **New**: auto generated filename for palette and flame save if none specified.
- **New**: auto generated preset name for palette and flame presets if none specified.
- **New**: removed SM Tab ( symmetry ) and added a point_symetry variation. Much more powerful and versatile.
- **New**: removed TM Tab ( global transformations ). It was useful
                 but you can do the same animating all the affine's Rot parameters and I saved a bit inside the chaos game.
- **New**: added 1 finalxform pre variation slot.
- **New**: save flame files with conservative xaos data output ( to match all the other applications as well )
- **New**: ability to save out a flame using either the source palette or the color corrected one.
- **New**: new palette data format much, much lighter. You can now create libraries of hundreds of them resulting in a very small file size.
                ( the preview palette's implementation didn't scale well for this purpose considering every flame always have 256 colors/keys )
- **New**: a bit faster, when multiple variations are used inside each iterator can be ~5% faster.
- **New**: simple but effective way to lock/protect a palette or flame library file you created from being overwritten accidentally by the tool.
- **New**: Added a set of palette libraries using the new data format and translated from the one available in Fractorium.
- **New**: button to reset pre and post affine if needed.
- **New**: button to reset the palette ramp.
- **New**: added button to update/reload the current IN flame preset to the SYS Tab ( always accessible )
- **New**: Multi functional save button for the Palette and Flame OUT file.
- **New**: quick, simple and intuitive way to write, append or overwrite a palette or flame inside each one library.
- **New**: added more web links inside the about tab.
- **New**: asset definition name has changed from "::sop/FLAME" to "::sop/FLAM3H".
                 As a result, Houdini will see this as a brand new plugin/asset.
                 This has been done to prevent old presets ( if any ) to clash and `sabotage` the asset with the new updates of this version.
- **New**: added information's buttons to display parts of parameter's documentation only available inside the OTL help otherwise ( blue F icons ).
- **Fix**: corrected pre variations behavior.
- **Fix**: iterator's Weight not being set on flame load when its value was Zero.
- **Fix**: "xaos: " command string is now smarter about what you type in.
- **Fix**: iterations on flame load not always using its default values.
- **Fix**: pre_blur variation not always being set on flame load.
- **Fix**: out of bounds palette's color values are now taken care of.
- **Fix**: Auger variation.
- **Fix**: Fan variation.
- **Fix**: iterators are now created with a default name.
- **Fix**: the "xaos:" keyword is now present as a default inside each iterator.
- **Fix**: improved OTL documentation.
- **Fix**: parameters tooltips now showing more descriptive and generous descriptions.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.5.2 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.5.2)  ##

#### FLAM3H™ ####

- **New**: Added Crop variation.
- **New**: Added Unpolar variation.
- **New**: Added Glynnia variation.
- **New**: Added more example files from Devianart.
- **Fix**: flame files created with older versions of Apophysis
  didn’t load due to missing key names in the file.
  Now it work and the missing keys are set to a default value.
- **Fix**: palette colors from flame load are now more vibrant.
- **Fix**: Palette HSV values now default to: (1, 1, 1) making possible to hue backward.
- **Fix**: Juliascope variation distance parameter not being set on flame load.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.5 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.5)  ##

#### FLAM3H™ ####

- **New**: Able to Load flame files ( “IN” Tab )
- **New**: Added flame files examples library to load them in.
- **New**: Auto set iterations count on flames load.
- **New**: Flame file loaded preset’s Stats/infos.
- **New**: Stats can display used variations.
- **New**: Stats can display missing variations.
- **New**: iterator shader’s values in line with Apophysis.
- **New**: Added both flam3 compatible and non compatible versions to the following variations:
                 cos, cosh, cot, coth, csc, csch, sec, sech, sin, sinh, tan and tanh. 
                 You can switch between the two versions from preferences->flam3 compatibility checkbox.
- **New**: Both iterator’s pre vars are now capable of parametrics.
- **New**: about box infos.
- **Fix**: Modulus.
- **Fix**: Edisc.
- **Fix**: Curve.
- **Fix**: Auger.
- **Fix**: Exp.
- **Fix**: Heart.
- **Fix**: Polynomial.
- **Fix**: Waves.
- **Fix**: Sech.
- **Fix**: Csc.
- **Fix**: wedge, wedge_julia, wedge_sph. They had their parameters order mixed up.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.3d indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.3d)  ##

#### FLAM3H™ ####

- Iterator and FF notes are now saved along with the copy/paste msg string.
- When setting the iterator count to ZERO also the FF tab parameters will reset to their default values.
- When setting the iterator count to ZERO the load default preset icon stay accessible.
- HSV back to being applied from inside the cvex code to keep interactivity while changing the ramp colors.
- Some parameter's name have been renamed to keep consistency.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.3c indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.3c)  ##

#### FLAM3H™ ####

- Added extra ramp to preview HSV values. ( not editable - viz only )
- HSV is now applied directly to the ramp instead of happening inside the TFFApalettesimple cvex code.
- Added the preference option to set the Houdini viewport scheme to Dark.
   It will remember the color scheme you had if not dark and revert back to it when unchecked. 
-  Added the preference option to set the viewport particle display to either Points or Pixels.
- cvex code improvements there and there.
- python code improvements there and there.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.3 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.3)  ##

#### FLAM3H™ ####

- More robust copy/paste method.
- Ability to copy and paste iterators between different FLAM3 nodes.
- Ability to copy and paste Final Flame transforms between different FLAM3 nodes.
- Ability to copy and paste single sections of an iterator or of a Final Flame transform.
   ex.: only shader values, only pre affine or post affine, only pre-variations or post-variations and so on, also between different FLAM3 nodes.
- Smarter copy and paste UI menus so that they can show useful messages and piece of data
   about what it is that you are copying and from where.
-  All copy and paste modes now support Animation: Keyframes and Expressions channels.
- Ability to clear/delete the stored data.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.2b indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.2b)  ##

#### FLAM3H™ ####

- Improved copy/paste of iterator' s values.
   Now you can copy/paste iterators between different FLAM3 nodes.
   The note parms will be set to tell you from witch FLAM3 node
   and iterator number the values are coming from when pasted.
- Removed the "Presets" file previously embedded in the asset.
- Load default preset now handled with python. Much more cleaner.
- Cleaner initial python setup, now using FLAM3 sub-module from section everywhere.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.2 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.2)  ##

#### FLAM3H™ ####

- You can now copy iterator's values from one to another.
- Updated Final Flame transform's parameters names.
- Better python setup. It is now going through the toolutils Houdini python module.
- Color palette menu library now update as soon as you load a palette library json file.
- Added an icon under SYS tab to load back the default Sierpinsky triangle preset.
- Fixed TAG viewport display not showing PRE variations and Final Flame POST variations.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.1c indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.1c)  ##

#### FLAM3H™ ####

- Added the ability to use Xaos in either **TO** or **FROM** mode.
  `You can find the option inside the preferences tab.`
- Updated OTL Help/Documentation a bit.
- Little code cleanup there and there.

<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>

</details>

<details>
<summary>
<img src="./icons/iconSVGR.svg" width="64" height="40" style="vertical-align: middle;">
<h1 style="display: inline;">2022 Releases</h1>
</summary>

<br>
<br>

## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.1 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.1)  ##

#### FLAM3H™ ####

- Fixed XAOS.
  Due to a Houdini bug I needed to redo the Xaos implementation. Now is correct.
- The new Xaos is ~10/15% faster than the preview one.
   Read the HDA help/documentation for more infos.
- Added 1 pre variation witch support parametric vars too, for a total of 3 pre variations each iterator.
- Added one post variation for the Final Flame transform for a total of 2 Final Post vars.
- Fixed ring2 variation parametrics parameters not being wired properly.
- Quickly added the ability to save and load palette based on the code found here:
   **[SideFX Forum ramp manager]( https://www.sidefx.com/forum/topic/81130/)**
   This is a placeholder as it will change/grow in the future.
- Little code cleanup there and there.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.0c indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.0c)  ##

#### FLAM3H™ ####

- More code cleanup.
- Shortened local var's names and attrib's names.
- Genome's data collection now slightly faster.
- Flames with many iterators should see a little speed increase of up to ~3%.
- Compiled file size ~10kb smaller.
- `TFFAvactive.vfl` has been renamed to `TFFAxaos.vfl` as well its host wrangle core node.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.0b indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.0b)  ##

#### FLAM3H™ ####

- Code cleanup everywhere.
- Compiled file size ~10kb smaller.
- DISC2 variation is ~18% faster.
- Slightly faster.
- Fixed a small bug in the camera handles.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.9.0 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.9.0)  ##

#### FLAM3H™ ####

- Added pre variations. ( non parametrics for now )
- XAOS now has a better sampling.
- Compiled the few remaining wrangles into CVEX so now the tool is self contained.
- Swapped VOPs nodes for the new wrangle core node. Feel more solid and modern in a way.
- UI got a little lifting.
- Code optimizations.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.8.9b indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.8.9b)  ##

#### FLAM3H™ ####

- Fixed a bug introduced with the preview release where the Alpha value was coming out wrong if XAOS was used.
- XAOS now has its own field. You can still use it as an extra description note if you like so.
- Slightly faster.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.8.8 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.8.8)  ##

#### FLAM3H™ ####

- XAOS is now automatically active only when used. ( before it was always active)
- As a result of the above, when not using XAOS it will be ~15/20% faster.
- Variation's functions are now living in their own header file.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.8.7 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.8.7)  ##

#### FLAM3H™ ####

- Added a first try of XAOS. Read the HDA documentation to learn how to use it within the tool UI.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.8.6 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.8.6)  ##

#### FLAM3H™ ####

- Color speed can now be a negative value too.
- Added color opacity, this allow to build simple but proper fractal flame containers.

<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>

</details>

<details>
<summary>
<img src="./icons/iconSVGR.svg" width="64" height="40" style="vertical-align: middle;">
<h1 style="display: inline;">2021 Releases</h1>
</summary>

<br>
<br>

## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.8.5 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.8.5)  ##

#### FLAM3H™ ####

- A bit faster ( ~5% on average. H19.x version being the faster )
- Improved HDA help/documentation.
- Added rotation parameter inside post affine as well.
- Final Flame post variation now has its own set of parameters and Tab for parametric variations.
- Please, use the new provided Presets files. They have more examples and are rebuilt using this version new UI.
- Removed symmetry global pivot parameter.
- Removed TMG translation parameter.
- Code clean up and improvements.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.8.0 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.8.0)  ##

#### FLAM3H™ ####

- Added rotation parameter inside iterators affine tab. This help when editing the fractal flame.
- The rotation will take the values of *X, Y, O* and apply a rotation. Note that the resulting affine coefficients are not updated in the UI but passed directly internally to the algorithm so that if you are copying values from Apophysis, then the rotation must be set to ZERO to match or you will apply a double transformation otherwise.
- Attribute @pscale now default to a value of 0.001.
- Now if an iterators weight is set to ZERO it will be considered disabled.
- Little code cleanup there and there.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.7.9 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.7.9)  ##

#### FLAM3H™ ####

- ~10/20% faster (depending on hardware).
- Conformed UI with new H19 parameters look.
- This is a Houdini 19.x only version. SideFX have made some big updates to the vcc compiler and the results shows!


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.7.8b indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.7.8b)  ##

#### FLAM3H™ H18.x ####

- Added POST Variation to Final Flame transform.
- ~40% faster first node instance creation time.
- ~5% faster overall.
- Added new presets file


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.7.7c3 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.7.7c3)  ##

#### FLAM3H™ H18.x ####

- Removed some leftover variables from variation.h and fixed an else statement inside genome.h


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.7.7c2 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.7.7c2)  ##

#### FLAM3H™ H18.x ####

- Fixed Final Flame transform POST affine not being used.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.7.7c indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.7.7c)  ##

#### FLAM3H™ H18.x ####

- Color mode now in line with Apophysis and the other ( uses Color Location and Blend Speed).
   To test it out I replicated a preset from Chaotica software inside Houdini.
   This was one of Chaotica's preset I loved the most and kept it as my milestone. Gloriously rendered with Mantra.
   Added new presets file to play with, include the Chaotica's match preset as well.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.7.6 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.7.6)  ##

#### FLAM3H™ H18.x ####

- Affine coefficients now have the same layout as Apophysis software. Improved genomeParametricBuild() function. New Presets file, override the old one ( back it up first ) as the UI layout as changed. Overall is ~10% faster.


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.7.5d indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.7.5d)  ##

#### FLAM3H™ H18.x ####

- Fixed POST affine and faster first node instance creation time


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.7.5c indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.7.5c)  ##

#### FLAM3H™ H18.x ####


<br>
<br>


## <img width="24" height="24" src="./icons/iconSVGR.svg" /> [<ins>v0.7.5 indie</ins>](https://github.com/alexnardini/FLAM3_for_SideFX_Houdini/releases/tag/v0.7.5)  ##

#### FLAM3H™ H18.x ####

<br>
<br>

</details>


<br/>
<br/>
<br/>
<br/>

_Copyright © 2021 F stands for liFe_<br/>