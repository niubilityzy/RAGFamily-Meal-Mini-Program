package com.algorithm;

import java.math.BigDecimal;
import java.math.RoundingMode;

public class NutritionCalculator {

    public static class NutrientNeeds {
        private BigDecimal bmr;
        private BigDecimal tdee;
        private BigDecimal protein;
        private BigDecimal carbs;
        private BigDecimal fat;

        public NutrientNeeds(BigDecimal bmr, BigDecimal tdee, BigDecimal protein, BigDecimal carbs, BigDecimal fat) {
            this.bmr = bmr;
            this.tdee = tdee;
            this.protein = protein;
            this.carbs = carbs;
            this.fat = fat;
        }

        public BigDecimal getBmr() {
            return bmr;
        }

        public void setBmr(BigDecimal bmr) {
            this.bmr = bmr;
        }

        public BigDecimal getTdee() {
            return tdee;
        }

        public void setTdee(BigDecimal tdee) {
            this.tdee = tdee;
        }

        public BigDecimal getProtein() {
            return protein;
        }

        public void setProtein(BigDecimal protein) {
            this.protein = protein;
        }

        public BigDecimal getCarbs() {
            return carbs;
        }

        public void setCarbs(BigDecimal carbs) {
            this.carbs = carbs;
        }

        public BigDecimal getFat() {
            return fat;
        }

        public void setFat(BigDecimal fat) {
            this.fat = fat;
        }
    }

    public static NutrientNeeds calculateNutrientNeeds(String gender, Integer age, BigDecimal height, BigDecimal weight, Integer activityLevel) {
        BigDecimal bmr = calculateBMR(gender, weight, height, age);
        BigDecimal tdee = calculateTDEE(bmr, activityLevel);
        BigDecimal protein = calculateProtein(weight, activityLevel);
        BigDecimal fat = calculateFat(tdee);
        BigDecimal carbs = calculateCarbs(tdee, protein, fat);

        return new NutrientNeeds(bmr, tdee, protein, carbs, fat);
    }

    private static BigDecimal calculateBMR(String gender, BigDecimal weight, BigDecimal height, Integer age) {
        BigDecimal bmr;
        if ("male".equalsIgnoreCase(gender)) {
            bmr = new BigDecimal("10").multiply(weight)
                    .add(new BigDecimal("6.25").multiply(height))
                    .subtract(new BigDecimal("5").multiply(new BigDecimal(age)))
                    .add(new BigDecimal("5"));
        } else {
            bmr = new BigDecimal("10").multiply(weight)
                    .add(new BigDecimal("6.25").multiply(height))
                    .subtract(new BigDecimal("5").multiply(new BigDecimal(age)))
                    .subtract(new BigDecimal("161"));
        }
        return bmr.setScale(2, RoundingMode.HALF_UP);
    }

    private static BigDecimal calculateTDEE(BigDecimal bmr, Integer activityLevel) {
        BigDecimal factor;
        switch (activityLevel) {
            case 1:
                factor = new BigDecimal("1.2");
                break;
            case 2:
                factor = new BigDecimal("1.375");
                break;
            case 3:
                factor = new BigDecimal("1.55");
                break;
            case 4:
                factor = new BigDecimal("1.725");
                break;
            case 5:
                factor = new BigDecimal("1.9");
                break;
            default:
                factor = new BigDecimal("1.2");
        }
        return bmr.multiply(factor).setScale(2, RoundingMode.HALF_UP);
    }

    private static BigDecimal calculateProtein(BigDecimal weight, Integer activityLevel) {
        BigDecimal gramsPerKg;
        if (activityLevel <= 2) {
            gramsPerKg = new BigDecimal("0.8");
        } else if (activityLevel <= 3) {
            gramsPerKg = new BigDecimal("1.2");
        } else {
            gramsPerKg = new BigDecimal("1.6");
        }
        return weight.multiply(gramsPerKg).setScale(2, RoundingMode.HALF_UP);
    }

    private static BigDecimal calculateFat(BigDecimal tdee) {
        BigDecimal fatCalories = tdee.multiply(new BigDecimal("0.25"));
        return fatCalories.divide(new BigDecimal("9"), 2, RoundingMode.HALF_UP);
    }

    private static BigDecimal calculateCarbs(BigDecimal tdee, BigDecimal protein, BigDecimal fat) {
        BigDecimal proteinCalories = protein.multiply(new BigDecimal("4"));
        BigDecimal fatCalories = fat.multiply(new BigDecimal("9"));
        BigDecimal carbsCalories = tdee.subtract(proteinCalories).subtract(fatCalories);
        return carbsCalories.divide(new BigDecimal("4"), 2, RoundingMode.HALF_UP);
    }
}
