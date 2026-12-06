# SRMformer: Structure-Aware Routing and Residual Modulation Transformer for Single Image Deraining

> **Release Status:** This paper is currently under review. The full training/testing source code and pretrained weights will be released upon acceptance. Restored results on all five paired benchmarks and the MATLAB evaluation scripts are already available below for verification.

## Abstract

Transformer-based and multi-stage single image deraining methods have achieved notable progress via long-range dependency modeling and global context aggregation. However, existing approaches typically rely on feature-similarity attention aggregation and directly add predicted refinement residuals to coarse outputs. When rain streaks overlap spatially with slender background edges, lack of explicit rain–structure disentanglement and adaptive residual control often leads to blurred structures, residual rain artifacts, or local over-restoration, while deep low-resolution high-channel bottlenecks incur substantial parameter overhead.

To address these challenges, we propose **SRMformer**, a two-stage **S**tructure-Aware **R**outing and **R**esidual **M**odulation Trans**former** for single image deraining:
1. **Compact Three-Level Backbone & Rain–Structure Feature Routing (RSFR):** In the preliminary deraining stage, SRMformer removes the deep 1/8-resolution high-channel bottleneck to significantly reduce parameters and deploys RSFR at high-resolution decoding scales. RSFR explicitly predicts rain-impact and background-structure cues to assign complementary routing weights between rain and background feature paths while jointly modulating both paths with background edge cues, preserving occluded structures while suppressing rain degradation.
2. **Reconstruction Gain-Driven Residual Modulation (RGDRM):** In the refinement stage, RGDRM integrates multi-scale repair conditions and cross-stage features to explicitly regulate residual refinement across three ordered sub-steps: (a) signed residual error estimation for correction direction, (b) constrained gated refinement for per-channel update magnitude, and (c) local reconstruction gain-guided fusion across four low-frequency structure and high-frequency detail candidates.

Extensive experiments on four synthetic benchmarks (`Rain200H`, `Rain200L`, `DID-Data`, `DDN-Data`) and two real-world benchmarks (`SPA-Data`, `Internet-Data`) demonstrate that SRMformer achieves competitive or state-of-the-art restoration performance with only **10.43 M** parameters—less than half the parameter count of recent Transformer baselines.

---

## Overview

<p align="center">
  <img src="images/overview.png" alt="Overall Architecture of SRMformer" width="100%" />
</p>

<details>
<summary><b>Click to view core module diagrams (RSFR &amp; RGDRM)</b></summary>

<p align="center">
  <img src="images/rsfr.png" alt="Rain-Structure Feature Routing (RSFR) Module" width="95%" />
  <br />
  <em>Rain–Structure Feature Routing (RSFR) module</em>
</p>

<p align="center">
  <img src="images/rgdrm.png" alt="Reconstruction Gain-Driven Residual Modulation (RGDRM) Module" width="100%" />
  <br />
  <em>Reconstruction Gain-Driven Residual Modulation (RGDRM) module</em>
</p>

</details>

---

## Usage

### Environment

Our experiments were conducted under the following environment configuration:

- CUDA 12.1
- Python 3.9
- PyTorch 2.4.1+cu121
- 4 × NVIDIA Tesla V100S (32 GB)

### Pretrained Weights

Pretrained checkpoints will be released upon acceptance of the paper.

### Training & Testing

The complete training and inference code will be publicly released upon acceptance of the paper.

---

## Results & Restored Images

Following standard single image deraining evaluation protocols, all PSNR and SSIM scores on paired benchmarks are computed on the **Y channel in YCbCr color space** using MATLAB:

1. *For `Rain200H`, `Rain200L`, and `SPA-Data`*: evaluated with [`eval/evaluate_PSNR_SSIM.m`](./eval/evaluate_PSNR_SSIM.m).
2. *For `DID-Data` and `DDN-Data`*: evaluated with [`eval/statistic.m`](./eval/statistic.m).

### Restored Results Download (SRMformer)

| Dataset | PSNR (dB) ↑ | SSIM ↑ | Restored Results |
| :--- | :---: | :---: | :---: |
| **Rain200H** | **32.60** | <u>0.9359</u> | [Google Drive](https://drive.google.com/file/d/1I8IkjOy7_Q8c6lv2r1xfuH16bZmO85Vz/view?usp=sharing) |
| **Rain200L** | <u>41.68</u> | <u>0.9902</u> | [Google Drive](https://drive.google.com/file/d/1NLcmHK8r8elhDuEGZAn0B2wy2Ltrw45Y/view?usp=sharing) |
| **DID-Data** | **35.60** | **0.9666** | [Google Drive](https://drive.google.com/file/d/1FinRjaTK5661oSaceaXIxHiyUfaTC7Cw/view?usp=sharing) |
| **DDN-Data** | **34.57** | **0.9608** | [Google Drive](https://drive.google.com/file/d/1Xy6ZevIZG_aSxtoatUv_otaEoU4ZywJv/view?usp=drive_link) |
| **SPA-Data** | **49.74** | <u>0.9940</u> | [Google Drive](https://drive.google.com/file/d/1kMcR7KZXj5mW8dKv1OJUV-dQSjC-FtwN/view?usp=drive_link) |

> **Bold** indicates the best result and <u>underline</u> indicates the second-best result among all compared methods.

### Quantitative Comparison on Five Paired Benchmarks

| Method | Venue | Rain200H (PSNR / SSIM) | Rain200L (PSNR / SSIM) | DID-Data (PSNR / SSIM) | DDN-Data (PSNR / SSIM) | SPA-Data (PSNR / SSIM) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| RESCAN | ECCV'18 | 26.75 / 0.8353 | 36.09 / 0.9697 | 33.38 / 0.9417 | 31.94 / 0.9345 | 38.11 / 0.9707 |
| PReNet | CVPR'19 | 29.04 / 0.8991 | 37.80 / 0.9814 | 33.17 / 0.9481 | 32.60 / 0.9459 | 40.16 / 0.9816 |
| MSPFN | CVPR'20 | 29.36 / 0.9034 | 38.58 / 0.9827 | 33.72 / 0.9550 | 32.99 / 0.9333 | 43.43 / 0.9843 |
| DualGCN | AAAI'21 | 31.15 / 0.9125 | 40.73 / 0.9886 | 34.37 / 0.9620 | 33.01 / 0.9489 | 44.18 / 0.9902 |
| MPRNet | CVPR'21 | 30.67 / 0.9110 | 39.47 / 0.9825 | 33.99 / 0.9590 | 33.10 / 0.9347 | 43.64 / 0.9844 |
| SPDNet | ICCV'21 | 31.28 / 0.9207 | 40.50 / 0.9875 | 34.57 / 0.9560 | 33.15 / 0.9457 | 43.20 / 0.9871 |
| Uformer | CVPR'22 | 30.80 / 0.9105 | 40.20 / 0.9860 | 35.02 / 0.9621 | 33.95 / 0.9545 | 46.13 / 0.9913 |
| Restormer | CVPR'22 | 32.00 / 0.9329 | 40.99 / 0.9890 | 35.29 / 0.9641 | 34.20 / 0.9571 | 47.98 / 0.9921 |
| DRSformer | CVPR'23 | 32.17 / 0.9326 | 41.23 / 0.9894 | 35.35 / 0.9646 | 34.35 / 0.9588 | 48.54 / 0.9924 |
| IDT | TPAMI'23 | 32.10 / 0.9344 | 40.74 / 0.9884 | 34.89 / 0.9623 | 33.84 / 0.9549 | 47.35 / 0.9930 |
| NeRD-Rain | CVPR'24 | 32.40 / **0.9373** | **41.71** / **0.9903** | <u>35.53</u> / 0.9659 | <u>34.45</u> / <u>0.9596</u> | <u>49.58</u> / <u>0.9940</u> |
| Regformer | TMM'26 | <u>32.46</u> / 0.9353 | 41.51 / 0.9900 | 35.43 / 0.9651 | 34.38 / 0.9591 | 48.60 / **0.9941** |
| DeRestormer | PR'26 | 32.10 / 0.9343 | 41.61 / 0.9901 | 35.52 / <u>0.9661</u> | 34.43 / 0.9594 | 49.21 / 0.9927 |
| **SRMformer (Ours)** | — | **32.60** / <u>0.9359</u> | <u>41.68</u> / <u>0.9902</u> | **35.60** / **0.9666** | **34.57** / **0.9608** | **49.74** / <u>0.9940</u> |

### No-Reference Evaluation on Real-World Internet-Data

| Metric | IDT | DRSformer | Restormer | SPDNet | NeRD-Rain | **SRMformer (Ours)** |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **NIQE ↓** | 4.1015 | 4.1571 | <u>3.9642</u> | 4.0219 | 4.1563 | **3.8309** |
| **BRISQUE ↓** | 26.3236 | 27.4678 | 28.4377 | <u>25.8442</u> | 26.6824 | **24.2541** |

### Parameter Efficiency on Rain200H

<p align="center">
  <img src="images/params_psnr.png" alt="Parameter Count vs. PSNR on Rain200H" width="58%" />
</p>

---

## Visual Comparisons

<p align="center">
  <img src="images/visual_comparison.png" alt="Visual Comparisons on Rain200H, DID-Data, and SPA-Data" width="100%" />
</p>

---

## Acknowledgement

Our implementation builds upon [Restormer](https://github.com/swz30/Restormer), [BasicSR](https://github.com/XPixelGroup/BasicSR), [DRSformer](https://github.com/cschenxiang/DRSformer), and [NeRD-Rain](https://github.com/cschenxiang/NeRD-Rain). We thank the authors for making their code and evaluation scripts publicly available.
