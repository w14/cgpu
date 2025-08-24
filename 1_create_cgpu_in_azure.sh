
wget 'https://github.com/Azure/az-cgpu-onboarding/releases/download/V4.1.2/cgpu-h100-auto-onboarding-linux.tar.gz'
tar -zxf cgpu-h100-auto-onboarding-linux.tar.gz
cd cgpu-h100-auto-onboarding-linux
time bash cgpu-h100-auto-onboarding.sh \
	-t 2d979cb9-960a-4f50-9831-d1c91e712a43 \
	-s 696a4adc-ca03-4a4d-aafa-c392e6b93fcd \
	-r rg-cgpu \
	-l westeurope \
	-a testusername \
	-p ~/.ssh/azure.pub \
	-i ~/.ssh/azure \
	-c "./cgpu-onboarding-package.tar.gz" \
	-v "cgpu-test2" \
	-o 200 \
	-n 1
