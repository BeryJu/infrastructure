all: lint

lint:
	ansible-lint -v --force-color \
			actions/cleanup.yaml \
			actions/update.yaml \
			actions/sentry-cleanup.yaml \
			site.yml

ansible:
	ANSIBLE_REMOTE_USER="ansible" \
		ANSIBLE_PRIVATE_KEY_FILE="./ansible.key" \
		ANSIBLE_HOST_KEY_CHECKING="false" \
		uv run ansible-playbook -v $(or $(filter-out $@ all,$(MAKECMDGOALS)),site.yml)
