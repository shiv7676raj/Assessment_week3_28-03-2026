from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.common.action_chains import ActionChains
from selenium.webdriver.support.wait import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC

driver=webdriver.Chrome()
driver.maximize_window()
wait=WebDriverWait(driver,15)
driver.get("https://www.vogue.in/")
shopping=wait.until(EC.element_to_be_clickable((By.XPATH,"//a[text()='Shopping']")))
shopping.click()
product=wait.until(EC.presence_of_element_located((By.XPATH,"//p[text()='Olive Crest (Wings)']")))
driver.execute_script("arguments[0].scrollIntoView();",product)
wait.until(EC.element_to_be_clickable((By.XPATH,'//img[@alt="Image may contain Accessories Adult Person and Headband"]'))).click()
wait.until(EC.number_of_windows_to_be(2))
windows=driver.window_handles
driver.switch_to.window(driver.window_handles[1])
name=wait.until(EC.visibility_of_element_located((By.XPATH,"//h1"))).text
print(name)
price=wait.until(EC.visibility_of_element_located((By.XPATH,"//span[@class='product-price-final product-price-final-sale']//span[2]"))).text
print(price)
# driver.quit()