.PHONY: deploy stop status

deploy:
	nomad job run app.nomad

stop:
	nomad job stop -purge browser

status:
	nomad job status browser
