# Low-Light Image Enhancement Using MATLAB

## Objective

The aim of this project is to improve the visibility of a dark image using a pretrained deep learning network in MATLAB without training a new model.

## Input Image

I used the provided low-light image, `Example_03.png`.

![Original dark image](Example_03.png)

## Modification

I changed the `darkFactor` value from `0.03` to `1.0`.

Original code:

```matlab
darkFactor = 0.03;
```

Modified code:

```matlab
darkFactor = 1.0;
```

The input image was already very dark, so I made this change to preserve its existing brightness before adding Gaussian noise and avoid unnecessary further darkening.

## Method

1. Download and load the pretrained low-light enhancement network.
2. Read the input image and resize it to 512 × 512 pixels.
3. Apply the brightness factor and add Gaussian noise.
4. Convert the noisy image to grayscale and duplicate it into four channels to simulate RAW input.
5. Use the pretrained network to enhance the image.
6. Display and save the results.

## Results

The enhanced image is visibly brighter than the original image. The text, edges and surface details are easier to see. Some noise and a slight colour tint remain in the enhanced result.

### Image Comparison

![Original, noisy and enhanced images](comparison.png)

### Enhanced Image

![Enhanced result](enhanced_result.png)

## Requirements

- MATLAB
- Image Processing Toolbox
- Deep Learning Toolbox
- Internet connection for the initial pretrained model download

## How to Run

Place the project files in the same folder, open the folder in MATLAB and enter the following command in the MATLAB Command Window:

```matlab
low_light_enhancement
```

The script saves `enhanced_result.png` and `comparison.png` automatically.

## Conclusion

The experiment demonstrates that a pretrained deep learning network can improve the visibility of a low-light image without additional training. Changing the brightness factor avoids making an already dark image even darker. The network receives simulated RAW input rather than genuine camera RAW data, and the results were evaluated visually rather than through quantitative image-quality measurements.

## Reference

[MathWorks – Low-Light Image Enhancement Using Deep Learning](https://www.mathworks.com/help/images/learning-to-see-in-the-dark.html)
