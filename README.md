# HyperDyne

This repository provides the data and implementation artifacts associated with the article **“HyperDyne: A Lightweight Parameterizable Hyperdimensional Computing Inference Architecture”**, submitted to *IEEE Open Journal of Circuits and Systems (OJCAS)*.

This paper extends [14]. The extended version includes background on hyperdimensional computing (HDC), a detailed description of the training methodology, a robustness evaluation, and new results from the ASIC implementation.


## Repository Structure

```text
HyperDyne/
├── ASIC_flow/
│   ├── logic_synthesis/
│   │   └── inputs/
│   └── physical_synthesis/
│       └── inputs/
├── Data/
│   ├── ASIC_reports/
│   │   ├── logic_synthesis/
│   │   │   ├── ISOLET/
│   │   │   ├── MNIST/
│   │   │   └── UCIHAR/
│   │   └── physical_synthesis/
│   └── Bit_Flip_Analysis/
├── Figures/
├── HDLs/
│   ├── ASIC/
│   │   ├── sim/
│   │   └── src/
│   └── FPGA/
│       ├── sim/
│       └── src/
└── Python_colabs/
    ├── Graphs/
    └── Training/
        ├── ISOLET_Training-and-Fault-Injection/
        ├── MNIST_Training-and-Fault-Injection/
        ├── Statistical-Analysis/
        └── UCIHAR_Training-and-Fault-Injection/
```

## Figure-to-File Mapping

The following table indicates where to find the scripts or files associated with each figure in the article. A dash (`—`) indicates that no corresponding repository path is currently specified.

| Figure | Repository path |
|:------:|-----------------|
| 1 | — |
| 2 | — |
| 3 | `/Python_colabs/Training/Statistical-Analysis/` |
| 4 | — |
| 5 | `/Python_colabs/Graphs/Graphs_Figure-5.ipynb` |
| 6 | `/Python_colabs/Graphs/Graphs_Figure-6.ipynb` |
| 7 | — |
| 8 | — |
| 9 | — |
| 10 | `/Python_colabs/Graphs/Graphs_Figure-10_Figure-12.ipynb` |
| 11 | — |
| 12 | `/Python_colabs/Graphs/Graphs_Figure-10_Figure-12.ipynb` |
| 13 | `/ASIC_flow/physical_synthesis/inputs/layout.tcl` |
| 14 | `/Python_colabs/Graphs/Graph_FIgure-14.ipynb` |

## References

The titles below link to the DOI landing page, publisher page, dataset repository, or an available paper copy. Links are provided to help readers locate the cited material; access to some publisher-hosted papers may require a subscription.

1. H. Lu, Z. Ma, X. Li, S. Bi, X. He, and K. Wang, “[TrafficHD: Efficient Hyperdimensional Computing for Real-Time Network Traffic Analytics](https://doi.org/10.1145/3649329.3657330),” in *2024 61st ACM/IEEE Design Automation Conference (DAC)*, pp. 1–6, 2024.

2. M. Gaddi, F. Ponzina, F. Asgarinejad, B. Aksanli, and T. Rosing, “[HyperECG: ECG Signal Inference From Radar With Hyperdimensional Computing](https://doi.org/10.1109/BIBE63649.2024.10820450),” in *2024 IEEE 24th International Conference on Bioinformatics and Bioengineering (BIBE)*, pp. 1–5, 2024.

3. J. F. Abedejos, F. A. Galapon, L. R. Quizon, A. Alvarez, and A. Chua, “[Performance Analysis of Encoding Schemes in Hyperdimensional Computing for EEG Signals](https://doi.org/10.1109/ICECS66544.2025.11270706),” in *2025 32nd IEEE International Conference on Electronics, Circuits and Systems (ICECS)*, pp. 1–4, 2025.

4. N. Watkinson, D. Devineni, V. Joe, T. Givargis, A. Nicolau, and A. Veidenbaum, “[Using Hyperdimensional Computing to Extract Features for the Detection of Type 2 Diabetes](https://doi.org/10.1109/IPDPSW59300.2023.00036),” in *2023 IEEE International Parallel and Distributed Processing Symposium Workshops (IPDPSW)*, pp. 149–156, 2023.

5. V. Ortega, S. Escolar, F. Rincón, J. Barba, J. Caba, and J. C. López, “[A High-Accuracy Hyperdimensional Computing Pipeline for IoT Anomaly Detection Based on a High-Quality Real-World Dataset](https://doi.org/10.1007/s42979-026-05336-3),” *SN Computer Science*, vol. 7, no. 7, p. 769, 2026.

6. M. R. Sarkar, R. Gaurav, G. S. Kumar, S. S. Chowdhury, and Y. Yi, “[Temporal Learning for Edge AI: Hyperdimensional Computing with Legendre Delay Networks](https://doi.org/10.1109/ICNC68183.2026.11416997),” in *2026 International Conference on Computing, Networking and Communications (ICNC)*, pp. 672–678, 2026.

7. P. Vergés, M. Heddes, I. Nunes, D. Kleyko, T. Givargis, and A. Nicolau, “[Classification Using Hyperdimensional Computing: A Review with Comparative Analysis](https://doi.org/10.1007/s10462-025-11181-2),” *Artificial Intelligence Review*, vol. 58, no. 6, p. 173, 2025.

8. A. G. Ayar, S. Aygun, M. H. Najafi, and M. Margala, “[Real-Time Hyperdimensional Computing for Lightweight Language Model Classifiers](https://doi.org/10.1109/DCAS69364.2026.11544987),” in *2026 IEEE 19th Dallas Circuits and Systems Conference (DCAS)*, pp. 1–4, 2026.

9. K. Schlegel, P. Neubert, and P. Protzel, “[HDC-MiniROCKET: Explicit Time Encoding in Time Series Classification with Hyperdimensional Computing](https://doi.org/10.1109/IJCNN55064.2022.9892158),” in *2022 International Joint Conference on Neural Networks (IJCNN)*, pp. 1–8, 2022.

10. M. S. Roodsari, J. Krautter, V. Meyers, and M. Tahoori, “[E³HDC: Energy Efficient Encoding for Hyper-Dimensional Computing on Edge Devices](https://doi.org/10.1109/FPL64840.2024.00045),” in *2024 34th International Conference on Field-Programmable Logic and Applications (FPL)*, pp. 274–280, 2024.

11. T. Yu, B. Wu, K. Chen, G. Zhang, and W. Liu, “[LAHDC: Logic-Aggregation-Based Query for Embedded Hyperdimensional Computing Accelerator](https://doi.org/10.1109/TCAD.2024.3420905),” *IEEE Transactions on Computer-Aided Design of Integrated Circuits and Systems*, vol. 44, no. 1, pp. 119–129, 2025.

12. T. Yu, B. Wu, K. Chen, G. Zhang, and W. Liu, “[Fully Learnable Hyperdimensional Computing Framework with Ultratiny Accelerator for Edge-Side Applications](https://doi.org/10.1109/TC.2023.3337316),” *IEEE Transactions on Computers*, vol. 73, no. 2, pp. 574–585, 2024.

13. S. Datta, R. A. G. Antonio, A. R. S. Ison, and J. M. Rabaey, “[A Programmable Hyper-Dimensional Processor Architecture for Human-Centric IoT](https://doi.org/10.1109/JETCAS.2019.2935464),” *IEEE Journal on Emerging and Selected Topics in Circuits and Systems*, vol. 9, no. 3, pp. 439–452, 2019.

14. V. G. Schultz, L. L. de Oliveira, and E. A. Carara, “[Truly Tiny Hyperdimensional Inference Architecture](https://doi.org/10.1109/SBCCI69725.2026.11706738),” in *2026 39th SBC/SBMicro/IEEE Symposium on Integrated Circuits and Systems Design (SBCCI)*, pp. 1–5, 2026.

15. P. Kanerva, “[The Spatter Code for Encoding Concepts at Many Levels](https://doi.org/10.1007/978-1-4471-2097-1_52),” in *ICANN ’94*, pp. 226–229, Springer, 1994.

16. M. Imani, S. Salamat, B. Khaleghi, M. Samragh, F. Koushanfar, and T. Rosing, “[SparseHD: Algorithm-Hardware Co-Optimization for Efficient High-Dimensional Computing](https://doi.org/10.1109/FCCM.2019.00034),” in *2019 IEEE 27th Annual International Symposium on Field-Programmable Custom Computing Machines (FCCM)*, pp. 190–198, 2019.

17. R. A. G. Antonio and A. B. Alvarez, “[Redundancy Pruning for Binary Hyperdimensional Computing Architectures](https://doi.org/10.1109/ISCAS48785.2022.9937640),” in *2022 IEEE International Symposium on Circuits and Systems (ISCAS)*, pp. 2097–2101, 2022.

18. K. I. I. Buelagala, G. S. Javier, S. A. A. Lipardo, J. C. E. Sorsona, S. J. A. S. Baquiran, L. R. A. Quizon, A. J. A. Tan, R. A. G. Antonio, F. A. R. Galapon, and A. B. Alvarez, “[Energy-Efficient Sparse Hyperdimensional Computing for Speech Recognition](https://doi.org/10.1109/ISOCC59558.2023.10396477),” in *2023 20th International SoC Design Conference (ISOCC)*, pp. 321–322, 2023.

19. M. S. Roodsari, J. Krautter, and M. Tahoori, “[OTFGEncoder-HDC: Hardware-Efficient Encoding Techniques for Hyperdimensional Computing](https://doi.org/10.23919/DATE58400.2024.10546523),” in *2024 Design, Automation & Test in Europe Conference (DATE)*, pp. 1–2, 2024.

20. B. Yu, X. Wang, D. Wang, Q. Li, and S. Qiao, “[ZRHDC: A Lightweight HDC Architecture with Zero ROM Overhead](https://doi.org/10.1109/TCSII.2025.3585931),” *IEEE Transactions on Circuits and Systems II: Express Briefs*, vol. 72, no. 9, pp. 1263–1267, 2025.

21. J.-Y. Li and W.-C. Fang, “[An Edge AI Accelerator Design Based on HDC Model for Real-Time EEG-Based Emotion Recognition System with RISC-V FPGA Platform](https://doi.org/10.1109/ISCAS58744.2024.10558319),” in *2024 IEEE International Symposium on Circuits and Systems (ISCAS)*, pp. 1–5, 2024.

22. Y. LeCun, C. Cortes, and C. J. C. Burges, “[The MNIST Database of Handwritten Digits](https://www.kaggle.com/datasets/hojjatk/mnist-dataset),” 1998.

23. R. Cole and M. Fanty, “[ISOLET](https://archive.ics.uci.edu/dataset/54/isolet),” *UCI Machine Learning Repository*, 1991.

24. J. Reyes-Ortiz, D. Anguita, A. Ghio, L. Oneto, and X. Parra, “[Human Activity Recognition Using Smartphones](https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones),” *UCI Machine Learning Repository*, 2013.

25. M. Imani, J. Morris, S. Bosch, H. Shu, G. De Micheli, and T. Rosing, “[AdaptHD: Adaptive Efficient Training for Brain-Inspired Hyperdimensional Computing](https://doi.org/10.1109/BIOCAS.2019.8918974),” in *2019 IEEE Biomedical Circuits and Systems Conference (BioCAS)*, pp. 1–4, 2019.

26. M. Imani, S. Bosch, S. Datta, S. Ramakrishna, S. Salamat, J. M. Rabaey, and T. Rosing, “[QuantHD: A Quantization Framework for Hyperdimensional Computing](https://doi.org/10.1109/TCAD.2019.2954472),” *IEEE Transactions on Computer-Aided Design of Integrated Circuits and Systems*, vol. 39, no. 10, pp. 2268–2278, 2020.

27. M. Schmuck, L. Benini, and A. Rahimi, “[Hardware Optimizations of Dense Binary Hyperdimensional Computing: Rematerialization of Hypervectors, Binarized Bundling, and Combinational Associative Memory](https://doi.org/10.1145/3314326),” *ACM Journal on Emerging Technologies in Computing Systems*, vol. 15, 2019.

28. S. Zhang, K. Juretus, and X. Jiao, “[Exploring Hyperdimensional Computing Robustness Against Hardware Errors](https://doi.org/10.1109/TC.2025.3547142),” *IEEE Transactions on Computers*, vol. 74, no. 6, pp. 1963–1977, 2025.

29. S. Salamat, M. Imani, and T. Rosing, “[Accelerating Hyperdimensional Computing on FPGAs by Exploiting Computational Reuse](https://doi.org/10.1109/TC.2020.2992662),” *IEEE Transactions on Computers*, vol. 69, no. 8, pp. 1159–1171, 2020.

30. M. Imani, Z. Zou, S. Bosch, S. A. Rao, S. Salamat, V. Kumar, Y. Kim, and T. Rosing, “[Revisiting Hyperdimensional Learning for FPGA and Low-Power Architectures](https://doi.org/10.1109/HPCA51647.2021.00028),” in *2021 IEEE International Symposium on High-Performance Computer Architecture (HPCA)*, pp. 221–234, 2021.

31. C. Turetta, M. Toqeer Ali, F. Demrozi, and G. Pravadelli, “[A Lightweight CNN for Real-Time Pre-Impact Fall Detection](https://doi.org/10.23919/DATE64628.2025.10993022),” in *2025 Design, Automation & Test in Europe Conference (DATE)*, pp. 1–7, 2025.

32. J.-U. Chu, I. Moon, and M.-S. Mun, “[A Real-Time EMG Pattern Recognition System Based on Linear-Nonlinear Feature Projection for a Multifunction Myoelectric Hand](https://doi.org/10.1109/TBME.2006.883695),” *IEEE Transactions on Biomedical Engineering*, vol. 53, no. 11, pp. 2232–2239, 2006.

33. C. Attig, N. Rauh, T. Franke, and J. F. Krems, “[System Latency Guidelines Then and Now – Is Zero Latency Really Considered Necessary?](https://doi.org/10.1007/978-3-319-58475-1_1),” in *Engineering Psychology and Cognitive Ergonomics: Cognition and Design*, pp. 3–14, Springer, 2017.

34. R. B. Miller, “[Response Time in Man-Computer Conversational Transactions](https://doi.org/10.1145/1476589.1476628),” in *AFIPS ’68 (Fall, part I)*, pp. 267–277, ACM, 1968.

35. T. Kaaresoja, S. Brewster, and V. Lantz, “[Towards the Temporally Perfect Virtual Button: Touch-Feedback Simultaneity and Perceived Quality in Mobile Touchscreen Press Interactions](https://doi.org/10.1145/2611387),” *ACM Transactions on Applied Perception*, vol. 11, 2014.

36. Y. Sun, Z. Liu, Y. Zhong, H. He, H. Yin, and G. Lin, “[MediaPipe Landmark-Based Inter-Frame Gesture Stability Determination Algorithm](https://doi.org/10.1109/CISCE65916.2025.11065549),” in *2025 IEEE 7th International Conference on Communications, Information System and Computer Engineering (CISCE)*, pp. 844–849, 2025.

37. Y. He, A. Xiao, T. Hu, F. Yang, H. Zhang, L.-R. Zheng, and Z. Zou, “[CAP-HDC: A CAM-Based Processor for Hyperdimensional Computing](https://doi.org/10.1109/ISCAS56072.2025.11043379),” in *2025 IEEE International Symposium on Circuits and Systems (ISCAS)*, pp. 1–5, 2025.

38. A. Xiao, X. Zhang, J. Yang, L. Zheng, and Z. Zou, “[Spiking-HDC: A Spiking Neural Network Processor with HDC Classifier Enabling Transfer Learning](https://doi.org/10.1109/ISCAS58744.2024.10558378),” in *2024 IEEE International Symposium on Circuits and Systems (ISCAS)*, pp. 1–5, 2024.

39. Z. Li, R. Bao, W. Zhang, F. Wang, J. Wang, R. Fang, H. Ren, N. Lin, J. Yue, C. Dou, Z. Wang, and D. Shang, “[2T2R RRAM-Based In-Memory Hyperdimensional Computing Encoder for Spatio-Temporal Signal Processing](https://doi.org/10.1109/TCSII.2024.3352120),” *IEEE Transactions on Circuits and Systems II: Express Briefs*, vol. 71, no. 5, pp. 2614–2618, 2024.

40. Y. Kim, M. Ibrahim, and J. M. Rabaey, “[HPU: A 168 pJ/op Multi-Purpose and Multi-Dimension Binary Hyper-Dimensional Processing Unit for Energy-Efficient Machine Learning](https://doi.org/10.1109/ESSERC66193.2025.11214002),” in *2025 IEEE European Solid-State Electronics Research Conference (ESSERC)*, pp. 1–4, 2025.