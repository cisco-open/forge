# Changelog

## [4.20.0](https://github.com/cisco-open/forge/compare/v4.19.0...v4.20.0) (2026-12-21)


### Features

* **arc:** upgrade ARC and EKS components with configurable versions ([#879](https://github.com/cisco-open/forge/issues/879)) ([a5590c7](https://github.com/cisco-open/forge/commit/a5590c79c0fbf464f1c0733ea02aad88ff4743cf))

## [4.19.0](https://github.com/cisco-open/forge/compare/v4.18.1...v4.19.0) (2026-12-08)


### Features

* **lambda:** support optional VPC attachment ([#863](https://github.com/cisco-open/forge/issues/863)) ([e88363a](https://github.com/cisco-open/forge/commit/e88363a816d7e8827200c868778e72dfdf6108d3))

## [4.18.1](https://github.com/cisco-open/forge/compare/v4.18.0...v4.18.1) (2026-11-02)


### Bug Fixes

* **eks:** apply Karpenter node class updates in place ([#817](https://github.com/cisco-open/forge/issues/817)) ([e8369b7](https://github.com/cisco-open/forge/commit/e8369b7c247c5b5d433fbeb6c14d48b887a67b3c))

## [4.18.0](https://github.com/cisco-open/forge/compare/v4.17.1...v4.18.0) (2026-10-02)


### Features

* add enable_app_registry opt-out to wrapper modules ([#764](https://github.com/cisco-open/forge/issues/764)) ([033fb47](https://github.com/cisco-open/forge/commit/033fb47eb552b62ddca63b3c2afc865c7bd9b450))

## [4.17.1](https://github.com/cisco-open/forge/compare/v4.17.0...v4.17.1) (2026-10-01)


### Bug Fixes

* **arc:** make storage class upgrades safe ([#756](https://github.com/cisco-open/forge/issues/756)) ([cd26eb7](https://github.com/cisco-open/forge/commit/cd26eb74c4c4669c73f4b2b45427aa50fe730da8))

## [4.17.0](https://github.com/cisco-open/forge/compare/v4.16.7...v4.17.0) (2026-09-30)


### Features

* add opt-out flag for deprecated AppRegistry ([#748](https://github.com/cisco-open/forge/issues/748)) ([46c7a4e](https://github.com/cisco-open/forge/commit/46c7a4eb28fdbb436495a3b454ec62b3c6d93070))

## [4.16.7](https://github.com/cisco-open/forge/compare/v4.16.6...v4.16.7) (2026-09-27)


### Bug Fixes

* **arc:** skip Karpenter resources for empty tenants ([#743](https://github.com/cisco-open/forge/issues/743)) ([bf64539](https://github.com/cisco-open/forge/commit/bf6453960db12126c1f0440049efb6182e76a62c))

## [4.16.6](https://github.com/cisco-open/forge/compare/v4.16.5...v4.16.6) (2026-09-24)


### Bug Fixes

* **eks:** preserve Karpenter controller capacity on destroy ([#737](https://github.com/cisco-open/forge/issues/737)) ([4cb75a3](https://github.com/cisco-open/forge/commit/4cb75a3128e690f34649d6a8d9bbb7cbb3a0c9d6))

## [4.16.5](https://github.com/cisco-open/forge/compare/v4.16.4...v4.16.5) (2026-09-23)


### Bug Fixes

* **eks:** make Karpenter teardown retry-safe ([#732](https://github.com/cisco-open/forge/issues/732)) ([5869f1e](https://github.com/cisco-open/forge/commit/5869f1e1031716606f8d1a66181d092e1f439f8d))

## [4.16.4](https://github.com/cisco-open/forge/compare/v4.16.3...v4.16.4) (2026-09-21)


### Bug Fixes

* **arc:** harden tenant migration handoff ([#721](https://github.com/cisco-open/forge/issues/721)) ([8561999](https://github.com/cisco-open/forge/commit/8561999063354b83879fc3ae808580bc357ab407))

## [4.16.3](https://github.com/cisco-open/forge/compare/v4.16.2...v4.16.3) (2026-09-15)


### Bug Fixes

* **eks:** wait for cluster admin access before Calico ([#709](https://github.com/cisco-open/forge/issues/709)) ([f178f29](https://github.com/cisco-open/forge/commit/f178f298086cc05b489293b4459e5c1f9725ab45))

## [4.16.2](https://github.com/cisco-open/forge/compare/v4.16.1...v4.16.2) (2026-09-10)


### Bug Fixes

* **arc:** suppress storage classes during migration ([#710](https://github.com/cisco-open/forge/issues/710)) ([b20706e](https://github.com/cisco-open/forge/commit/b20706e646284db83a0f6665550fca1f54cdd24a))
* **observability:** improve the Dashboards a little bit ([#701](https://github.com/cisco-open/forge/issues/701)) ([ad8ca7c](https://github.com/cisco-open/forge/commit/ad8ca7c393441ff9266ac2540a58cf02b1f4610b))
* **splunk:** isolate dispatcher Lambda packages ([#697](https://github.com/cisco-open/forge/issues/697)) ([49d43c1](https://github.com/cisco-open/forge/commit/49d43c10b156dabd067fae8a610a5e011b9132f8))

## [4.16.1](https://github.com/cisco-open/forge/compare/v4.16.0...v4.16.1) (2026-09-01)


### Bug Fixes

* **teleport:** allow tenant pod exec ([#695](https://github.com/cisco-open/forge/issues/695)) ([b510b97](https://github.com/cisco-open/forge/commit/b510b97a10c1126daeb118f082f1a82695a356a0))

## [4.16.0](https://github.com/cisco-open/forge/compare/v4.15.1...v4.16.0) (2026-09-01)


### Features

* **eks:** update Calico to 3.32.2 ([#693](https://github.com/cisco-open/forge/issues/693)) ([cb4a13b](https://github.com/cisco-open/forge/commit/cb4a13b4942bd5d02f475328301c76b4f0a70f38))
* **eks:** update Karpenter chart to 1.14.0 ([#692](https://github.com/cisco-open/forge/issues/692)) ([8eefab1](https://github.com/cisco-open/forge/commit/8eefab11952ddc351ded0c8d53cc3eb11b136ac3))

## [4.15.1](https://github.com/cisco-open/forge/compare/v4.15.0...v4.15.1) (2026-08-31)


### Bug Fixes

* **karpenter:** add EBS CSI startup taints ([#688](https://github.com/cisco-open/forge/issues/688)) ([8cc83ac](https://github.com/cisco-open/forge/commit/8cc83ac75ac6a86d032ea0e2d6fb2eb26314bee6))

## [4.15.0](https://github.com/cisco-open/forge/compare/v4.14.0...v4.15.0) (2026-08-31)


### Features

* **arc:** allow Karpenter NodePool overrides ([#685](https://github.com/cisco-open/forge/issues/685)) ([9b58c7d](https://github.com/cisco-open/forge/commit/9b58c7d2f6eb1b8d7d9537a63924a3803f0af624))
* **eks:** allow Karpenter NodePool overrides ([#684](https://github.com/cisco-open/forge/issues/684)) ([1d9db8f](https://github.com/cisco-open/forge/commit/1d9db8f0d2ed92bf418970d4acae8e1bced8b27d))

## [4.14.0](https://github.com/cisco-open/forge/compare/v4.13.2...v4.14.0) (2026-08-13)


### Features

* **runners:** adapt nested v2 configuration contract ([#654](https://github.com/cisco-open/forge/issues/654)) ([5b75fd8](https://github.com/cisco-open/forge/commit/5b75fd8ae9439610ad1edc50642848dc58c6fc71))

## [4.13.2](https://github.com/cisco-open/forge/compare/v4.13.1...v4.13.2) (2026-08-13)


### Bug Fixes

* ignore acl ([#651](https://github.com/cisco-open/forge/issues/651)) ([e23985e](https://github.com/cisco-open/forge/commit/e23985efd676f392e1f553c9679b22557ee38fd6))

## [4.13.1](https://github.com/cisco-open/forge/compare/v4.13.0...v4.13.1) (2026-08-12)


### Bug Fixes

* **splunk:** make Data Manager reconciler names unique ([#647](https://github.com/cisco-open/forge/issues/647)) ([c1fa284](https://github.com/cisco-open/forge/commit/c1fa284afcc13d85a973648852afa8c0300298ec))
* **splunk:** prevent CloudWatch props ACL recreation ([#648](https://github.com/cisco-open/forge/issues/648)) ([d9a615e](https://github.com/cisco-open/forge/commit/d9a615ed9f81d32f72209927cfe2ff2376b3f5c6))

## [4.13.0](https://github.com/cisco-open/forge/compare/v4.12.0...v4.13.0) (2026-08-11)


### Features

* **microvm:** add regional publishing foundation ([#635](https://github.com/cisco-open/forge/issues/635)) ([d9be0f9](https://github.com/cisco-open/forge/commit/d9be0f91922fc0b4c5eaaea83cdb084bc816c0dd))
* **runners:** adopt nested EC2 provider configuration ([#638](https://github.com/cisco-open/forge/issues/638)) ([5937cf6](https://github.com/cisco-open/forge/commit/5937cf6a7441577b1af49d4f19271894373b1885))


### Bug Fixes

* **helpers:** remove License Manager service-linked role ([#642](https://github.com/cisco-open/forge/issues/642)) ([8f08eec](https://github.com/cisco-open/forge/commit/8f08eecd446e97d284349ca0c5c9084213b8a388))
* **runners:** preserve example pre-install userdata ([#645](https://github.com/cisco-open/forge/issues/645)) ([7f0fd09](https://github.com/cisco-open/forge/commit/7f0fd09e7ee255ff7c8683d0c658294a1669f14c))

## [4.12.0](https://github.com/cisco-open/forge/compare/v4.11.3...v4.12.0) (2026-08-11)


### Features

* **splunk:** manage Data Manager Lambda log groups ([#637](https://github.com/cisco-open/forge/issues/637)) ([57d0e6d](https://github.com/cisco-open/forge/commit/57d0e6d81882c3f609c15caa2d5852b259896ce1))

## [4.11.3](https://github.com/cisco-open/forge/compare/v4.11.2...v4.11.3) (2026-08-11)


### Bug Fixes

* **splunk:** restore Data Manager delete flow ([#639](https://github.com/cisco-open/forge/issues/639)) ([a451322](https://github.com/cisco-open/forge/commit/a451322baa516313c4ef450c75ea98d06fd04437))

## [4.11.2](https://github.com/cisco-open/forge/compare/v4.11.1...v4.11.2) (2026-08-06)


### Bug Fixes

* **splunk:** harden Data Manager discovery ([#632](https://github.com/cisco-open/forge/issues/632)) ([9555e52](https://github.com/cisco-open/forge/commit/9555e52ea7977e00d58833b610c9da664c295245))
* **splunk:** preserve configuration ACLs ([#633](https://github.com/cisco-open/forge/issues/633)) ([014c66b](https://github.com/cisco-open/forge/commit/014c66b993eeb866a62ba8d0da8f0ed7d3858ed3))

## [4.11.1](https://github.com/cisco-open/forge/compare/v4.11.0...v4.11.1) (2026-08-06)


### Bug Fixes

* **splunk-conf:** ignore trackPipelineLatency drift ([#629](https://github.com/cisco-open/forge/issues/629)) ([3dc7235](https://github.com/cisco-open/forge/commit/3dc7235d7362bd5774d79349262a615b22b0a525))

## [4.11.0](https://github.com/cisco-open/forge/compare/v4.10.0...v4.11.0) (2026-08-05)


### Features

* **deps:** manage Lambda layer revisions with Renovate ([#615](https://github.com/cisco-open/forge/issues/615)) ([a199d92](https://github.com/cisco-open/forge/commit/a199d92de53d8f30d149ceb923d67297513df9e9))
* **observability:** add metric API ingestion health dashboard ([#616](https://github.com/cisco-open/forge/issues/616)) ([7920cff](https://github.com/cisco-open/forge/commit/7920cff7a85374bc0172ca6f3979f7377b147777))
* **renovate:** show Lambda layer package versions ([#625](https://github.com/cisco-open/forge/issues/625)) ([6bb90da](https://github.com/cisco-open/forge/commit/6bb90dac647dbf45368c7b4a02978ccc4fcc14e7))
* **runners:** add job log S3 notifications ([#619](https://github.com/cisco-open/forge/issues/619)) ([cf8c5cd](https://github.com/cisco-open/forge/commit/cf8c5cd8bd53439f8e60738a48a5a36a0e22e045))
* **splunk:** add S3 log inputs ([#624](https://github.com/cisco-open/forge/issues/624)) ([52e4f69](https://github.com/cisco-open/forge/commit/52e4f698e7e8c68be9f556f56b60b4acaa76fdfe))


### Bug Fixes

* **renovate:** update Lambda layers safely ([#620](https://github.com/cisco-open/forge/issues/620)) ([4113126](https://github.com/cisco-open/forge/commit/411312652c4c349339e4cb2cf25d825da96ae0d7))

## [4.10.0](https://github.com/cisco-open/forge/compare/v4.9.4...v4.10.0) (2026-08-03)


### Features

* **splunk:** tag managed metric stream ([#612](https://github.com/cisco-open/forge/issues/612)) ([56fe16d](https://github.com/cisco-open/forge/commit/56fe16deee0b514fa31de246184381736d6c9174))


### Bug Fixes

* **billing:** parse AppRegistry application IDs ([#611](https://github.com/cisco-open/forge/issues/611)) ([11917f4](https://github.com/cisco-open/forge/commit/11917f4f375eb95be91bf8451573b814cb2f7952))

## [4.9.4](https://github.com/cisco-open/forge/compare/v4.9.3...v4.9.4) (2026-08-03)


### Bug Fixes

* remove service application from github_webhook_relay_destination ([#607](https://github.com/cisco-open/forge/issues/607)) ([b49c8ab](https://github.com/cisco-open/forge/commit/b49c8abc05a14ea0f8ac47aa04912c6e590fe1c6))
* **splunk:** update runner queries for v7.10.1 ([#609](https://github.com/cisco-open/forge/issues/609)) ([e8081cc](https://github.com/cisco-open/forge/commit/e8081cc3b04ecaabce0f3ec15c6855f6d5d66a96))

## [4.9.3](https://github.com/cisco-open/forge/compare/v4.9.2...v4.9.3) (2026-08-01)


### Bug Fixes

* **runners:** rename AWS dynamic labels policy ([#603](https://github.com/cisco-open/forge/issues/603)) ([30fb204](https://github.com/cisco-open/forge/commit/30fb204c42871bea5acf218bb302d18c7dde4604))

## [4.9.2](https://github.com/cisco-open/forge/compare/v4.9.1...v4.9.2) (2026-07-29)


### Bug Fixes

* **runner-logs:** correct delivery failure detector ([#598](https://github.com/cisco-open/forge/issues/598)) ([2e5871a](https://github.com/cisco-open/forge/commit/2e5871a999adbc5a9f10d874fb77b35a8294b71f))

## [4.9.1](https://github.com/cisco-open/forge/compare/v4.9.0...v4.9.1) (2026-07-29)


### Bug Fixes

* **splunk:** make data manager application names unique ([#596](https://github.com/cisco-open/forge/issues/596)) ([64ebf6e](https://github.com/cisco-open/forge/commit/64ebf6ecdf490cb1e28e75061f2d7e80f732c1af))

## [4.9.0](https://github.com/cisco-open/forge/compare/v4.8.0...v4.9.0) (2026-07-29)


### Features

* **arc:** export high-cardinality metrics ([#589](https://github.com/cisco-open/forge/issues/589)) ([2aaf962](https://github.com/cisco-open/forge/commit/2aaf9625226e7128c8b0b21d7f9ddc10a56eaa38))
* **o11y:** add ARC runner operations dashboard ([#594](https://github.com/cisco-open/forge/issues/594)) ([98ea15e](https://github.com/cisco-open/forge/commit/98ea15e4b5670160d416252d8ef64b2247f556ad))


### Bug Fixes

* **eks:** keep AppRegistry tag key static ([#592](https://github.com/cisco-open/forge/issues/592)) ([224b78f](https://github.com/cisco-open/forge/commit/224b78fbafd429b54a77530d97d9256d43da356d))
* **observability:** remove alert chart plot options ([#591](https://github.com/cisco-open/forge/issues/591)) ([0ce0b5f](https://github.com/cisco-open/forge/commit/0ce0b5ffa131b51737cd43e2f37c25fd1329a6f4))
* **runner-logs:** improve ingestion recovery signals ([#588](https://github.com/cisco-open/forge/issues/588)) ([8da3428](https://github.com/cisco-open/forge/commit/8da34282446d0bca4e795038b2540335fca7a134))
* **service-catalog:** support cluster-scoped application names ([#590](https://github.com/cisco-open/forge/issues/590)) ([e465be7](https://github.com/cisco-open/forge/commit/e465be73454f775c8fe80ef1fefb824db4ac0bf2))

## [4.8.0](https://github.com/cisco-open/forge/compare/v4.7.0...v4.8.0) (2026-07-29)


### Features

* **logs:** trace runner log message processing ([#582](https://github.com/cisco-open/forge/issues/582)) ([3feefb5](https://github.com/cisco-open/forge/commit/3feefb5f84310eca88aa0fa3ed70cc76c1ab1de2))
* **runners:** tag resources with module version ([#581](https://github.com/cisco-open/forge/issues/581)) ([6a2c995](https://github.com/cisco-open/forge/commit/6a2c995b4e888fb90f94ff19ae69e06fdf717810))


### Bug Fixes

* **eks:** disable automatic instance refresh ([#572](https://github.com/cisco-open/forge/issues/572)) ([8492fd6](https://github.com/cisco-open/forge/commit/8492fd658c72c70fd09b4713ffe32eb9b6d699df))
* **forge-runners:** harden archiver SSM retries ([#585](https://github.com/cisco-open/forge/issues/585)) ([19c94f0](https://github.com/cisco-open/forge/commit/19c94f031841e472ce3971eade532e361c5f9be9))

## [4.7.0](https://github.com/cisco-open/forge/compare/v4.6.0...v4.7.0) (2026-07-28)


### Features

* **billing:** attribute shared module costs ([#565](https://github.com/cisco-open/forge/issues/565)) ([e877fd4](https://github.com/cisco-open/forge/commit/e877fd45e0fcabfb8aab7833055f799e800e2d1c))
* **observability:** add runner log tuning health gates ([#563](https://github.com/cisco-open/forge/issues/563)) ([2c061e9](https://github.com/cisco-open/forge/commit/2c061e9e66fd358778221c317fd1f0d5ad26cd16))
* **observability:** separate stuck-job and global-lock health ([#570](https://github.com/cisco-open/forge/issues/570)) ([b5cddec](https://github.com/cisco-open/forge/commit/b5cddece7bdb36361611765cf2cf9a0c19198586))


### Bug Fixes

* **forge-runners:** retry GitHub global lock requests ([#559](https://github.com/cisco-open/forge/issues/559)) ([e97abc1](https://github.com/cisco-open/forge/commit/e97abc1825388f27fa8c7e5cfe0584d5badf1481))
* **lambdas:** harden transient dependency handling ([#562](https://github.com/cisco-open/forge/issues/562)) ([768e1c4](https://github.com/cisco-open/forge/commit/768e1c442c772430df211bccbedbb88965c2d49f))
* **logs:** checkpoint and split runner log ingestion ([#561](https://github.com/cisco-open/forge/issues/561)) ([a7a39d4](https://github.com/cisco-open/forge/commit/a7a39d4c1637762bf72dfcc33247dc679eb5cb94))
* **observability:** alert on runner log delivery integrity ([#566](https://github.com/cisco-open/forge/issues/566)) ([e79e01a](https://github.com/cisco-open/forge/commit/e79e01a6ebd677a46cb6ec013bb29344aa6eef9f))
* **observability:** canonicalize Lambda metric dimensions ([#569](https://github.com/cisco-open/forge/issues/569)) ([483fd41](https://github.com/cisco-open/forge/commit/483fd4170e6f54caebe2f4888a80e7ad4a4a4032))
* **observability:** separate webhook dispatch and relay health ([#568](https://github.com/cisco-open/forge/issues/568)) ([2ceb123](https://github.com/cisco-open/forge/commit/2ceb12360b55d68728ab0c9970039f50100ab151))

## [4.6.0](https://github.com/cisco-open/forge/compare/v4.5.1...v4.6.0) (2026-07-28)


### Features

* **logs:** add runner log DLQ redrive ([#555](https://github.com/cisco-open/forge/issues/555)) ([abbf49e](https://github.com/cisco-open/forge/commit/abbf49e1b48152b86f79b72e852f398100608b63))
* **observability:** add platform health detectors ([#552](https://github.com/cisco-open/forge/issues/552)) ([9c1a6d1](https://github.com/cisco-open/forge/commit/9c1a6d1cefed0744e3a8bc9eea391fea492a64de))


### Bug Fixes

* **integrations:** preserve Splunk permissions during destroy ([#554](https://github.com/cisco-open/forge/issues/554)) ([c1d76f4](https://github.com/cisco-open/forge/commit/c1d76f4b12007bf490f56e8aff1494f44047237f))
* **observability:** close detector coverage gaps ([#553](https://github.com/cisco-open/forge/issues/553)) ([7ca522c](https://github.com/cisco-open/forge/commit/7ca522cf0e4d6edc438d1cd94a916d9a3ca69943))
* **observability:** exclude read-only filesystems from disk panels ([#549](https://github.com/cisco-open/forge/issues/549)) ([d170a6e](https://github.com/cisco-open/forge/commit/d170a6e4816f7df5853eb8984c8c1c72a797c0c7))
* **observability:** extend service-limit chart window ([#550](https://github.com/cisco-open/forge/issues/550)) ([5c606da](https://github.com/cisco-open/forge/commit/5c606da4bed3a0eae9a073ae6978a302cc64cb69))
* **observability:** increase dependency monitor retries ([#557](https://github.com/cisco-open/forge/issues/557)) ([2ddaf13](https://github.com/cisco-open/forge/commit/2ddaf1312f0c7f6ac79098ed757e0c5ab83f1b04))

## [4.5.1](https://github.com/cisco-open/forge/compare/v4.5.0...v4.5.1) (2026-07-27)


### Bug Fixes

* **lambdas:** configure retries for SSM clients ([#546](https://github.com/cisco-open/forge/issues/546)) ([f98dbb8](https://github.com/cisco-open/forge/commit/f98dbb87272ae8974778dfb2a29fab0d0892ea65))
* **runner-groups:** retry transient GitHub reads ([#545](https://github.com/cisco-open/forge/issues/545)) ([08a99fb](https://github.com/cisco-open/forge/commit/08a99fbd2ea3e8b3f179b57c82d03e90df4fe7f1))

## [4.5.0](https://github.com/cisco-open/forge/compare/v4.4.1...v4.5.0) (2026-07-25)


### Features

* **observability:** expose Forge module ref through standard tags ([#541](https://github.com/cisco-open/forge/issues/541)) ([d9bcc1c](https://github.com/cisco-open/forge/commit/d9bcc1cd2c9d39c029860655bb02636efeac0c46))
* **observability:** own EC2 runner health detectors ([#538](https://github.com/cisco-open/forge/issues/538)) ([b6872e0](https://github.com/cisco-open/forge/commit/b6872e05a6cfdc74e54b8f03448ef7b77f9d583d))
* **webhook:** enable API Gateway access logs ([#530](https://github.com/cisco-open/forge/issues/530)) ([58dae30](https://github.com/cisco-open/forge/commit/58dae307124867e05114657bfe27493f836e6f38))


### Bug Fixes

* **job-logs:** ignore events missing identifiers ([#534](https://github.com/cisco-open/forge/issues/534)) ([ceac8e6](https://github.com/cisco-open/forge/commit/ceac8e6ac74540bc9d730ef5e8caccce623d86fc))
* **job-logs:** mitigate archiver out-of-memory failures ([#529](https://github.com/cisco-open/forge/issues/529)) ([bcc923b](https://github.com/cisco-open/forge/commit/bcc923bf927131434a48d7724ee20b5252484ca5))
* **logs:** fail runner-log delivery after retries ([#533](https://github.com/cisco-open/forge/issues/533)) ([cf987bd](https://github.com/cisco-open/forge/commit/cf987bd17c8dde484a7c13b25ee7488e3582bd64))
* **observability:** align OTel host coverage ([#537](https://github.com/cisco-open/forge/issues/537)) ([2e6af4d](https://github.com/cisco-open/forge/commit/2e6af4d0b73aed058dd3fb0e90d417e7207ac47f))
* **observability:** correlate Kubernetes runner failures ([#539](https://github.com/cisco-open/forge/issues/539)) ([e7dd558](https://github.com/cisco-open/forge/commit/e7dd558fe665eec2617752c3c95656287cd23cb7))
* **observability:** extract shared Lambda fields ([#528](https://github.com/cisco-open/forge/issues/528)) ([5652dcd](https://github.com/cisco-open/forge/commit/5652dcd7db8a88e1f921306bcc36c9914b53e682))
* **opencost:** use exporter cluster dimension ([#536](https://github.com/cisco-open/forge/issues/536)) ([bdb9941](https://github.com/cisco-open/forge/commit/bdb994154e06bfaed45c218e4053dacc234a0f0b))
* **trust:** reduce validation frequency ([#531](https://github.com/cisco-open/forge/issues/531)) ([5c3a009](https://github.com/cisco-open/forge/commit/5c3a009083436043112cf9c586e31f1f0890b1f3))
* **webhook:** handle invalid signatures ([#532](https://github.com/cisco-open/forge/issues/532)) ([3871908](https://github.com/cisco-open/forge/commit/38719080eddb9a254505e905151f3e702f32b03e))


### Performance Improvements

* **trust:** validate tenant roles concurrently ([#535](https://github.com/cisco-open/forge/issues/535)) ([73a6f95](https://github.com/cisco-open/forge/commit/73a6f950f049f1190c6ef9ce7fc4a0b5e604d445))

## [4.4.1](https://github.com/cisco-open/forge/compare/v4.4.0...v4.4.1) (2026-07-25)


### Bug Fixes

* **observability:** link detectors to dashboard charts ([#526](https://github.com/cisco-open/forge/issues/526)) ([ae1f0c6](https://github.com/cisco-open/forge/commit/ae1f0c6702799b63225d1ad89db220dbe8e5fa91))

## [4.4.0](https://github.com/cisco-open/forge/compare/v4.3.0...v4.4.0) (2026-07-25)


### Features

* **observability:** add AWS regional health dashboard ([#514](https://github.com/cisco-open/forge/issues/514)) ([8cc9f83](https://github.com/cisco-open/forge/commit/8cc9f830d707e21235d0132fee2fe6aa8df970a2))
* **observability:** add AWS service limits dashboard ([#515](https://github.com/cisco-open/forge/issues/515)) ([35afc93](https://github.com/cisco-open/forge/commit/35afc934797db6e67f58d4da48e8279ed4e11e65))
* **observability:** add dependency probes dashboard ([#516](https://github.com/cisco-open/forge/issues/516)) ([d1d29a1](https://github.com/cisco-open/forge/commit/d1d29a168e2e9bd8e0a65689da465b0c20456c70))
* **observability:** add EC2 runner job right-sizing charts ([#513](https://github.com/cisco-open/forge/issues/513)) ([db785b6](https://github.com/cisco-open/forge/commit/db785b6f34069673c242f392482843548ce79c3b))
* **observability:** add Kinesis control-plane dashboard ([#517](https://github.com/cisco-open/forge/issues/517)) ([8704c96](https://github.com/cisco-open/forge/commit/8704c96eb7ddc3889d3ca40f3975b279a3b46d2d))
* **observability:** add Lambda control-plane dashboard ([#518](https://github.com/cisco-open/forge/issues/518)) ([90a0329](https://github.com/cisco-open/forge/commit/90a0329d50f7c14afc7d45e84b0536652e347579))
* **observability:** add regional dependency monitoring ([#507](https://github.com/cisco-open/forge/issues/507)) ([3ff86aa](https://github.com/cisco-open/forge/commit/3ff86aafbe2f8aa5aaa7e50ac9ffc643d9dcc671))
* **observability:** add S3 control-plane dashboard ([#521](https://github.com/cisco-open/forge/issues/521)) ([1b190ad](https://github.com/cisco-open/forge/commit/1b190ad33daa2e38083bbf6148f0b460fb25c45a))
* **observability:** add SQS control-plane dashboard ([#519](https://github.com/cisco-open/forge/issues/519)) ([26120e8](https://github.com/cisco-open/forge/commit/26120e85cb8f0ae1ea86140473841e7a6b545da8))
* **observability:** add tenant S3 dashboard ([#520](https://github.com/cisco-open/forge/issues/520)) ([6f582d6](https://github.com/cisco-open/forge/commit/6f582d69edab1f75525d61f83089b8ec0b6e55ad))
* **observability:** complete Forge dashboard operator model ([#504](https://github.com/cisco-open/forge/issues/504)) ([04a3a25](https://github.com/cisco-open/forge/commit/04a3a2547c138c04b6c862340ec9936404da95e6))
* **observability:** improve Forge detector signal quality ([#502](https://github.com/cisco-open/forge/issues/502)) ([170f4a2](https://github.com/cisco-open/forge/commit/170f4a2d2c59bee5cb6f1e2d3100367fe66036d7))
* **observability:** improve Forge operational dashboards ([#503](https://github.com/cisco-open/forge/issues/503)) ([cde820d](https://github.com/cisco-open/forge/commit/cde820d86fad8afa9827cf664df556fedcb2ae14))
* **observability:** improve Forge operational insights ([#501](https://github.com/cisco-open/forge/issues/501)) ([e958b8b](https://github.com/cisco-open/forge/commit/e958b8b114de54b7df66eeaa083874ae6828de95))
* **observability:** improve Kubernetes control-plane health ([#522](https://github.com/cisco-open/forge/issues/522)) ([71f5c4f](https://github.com/cisco-open/forge/commit/71f5c4fd31c50e8f46adc80e6045ed49d621fb40))
* **platform:** publish GitHub routing metadata ([#510](https://github.com/cisco-open/forge/issues/510)) ([ff1b447](https://github.com/cisco-open/forge/commit/ff1b447d2b9bbaabc74941cfcfe8ba2ba3140c8e))
* **splunk:** add dependency monitor secrets ([#511](https://github.com/cisco-open/forge/issues/511)) ([993a84c](https://github.com/cisco-open/forge/commit/993a84c4bc6784766e449d9cf236c295c40e2cd4))
* **splunk:** add regional dependency monitor ([#512](https://github.com/cisco-open/forge/issues/512)) ([a8b0fc9](https://github.com/cisco-open/forge/commit/a8b0fc952a697adbdcaebf7633bb9804eb66b935))


### Bug Fixes

* **lambdas:** ignore terminal runner lifecycle errors ([#508](https://github.com/cisco-open/forge/issues/508)) ([12fce19](https://github.com/cisco-open/forge/commit/12fce19258f5c52bff70f0eeeaec8596a269ebeb))
* **observability:** correct dashboard windows and detector signals ([#499](https://github.com/cisco-open/forge/issues/499)) ([0e20efe](https://github.com/cisco-open/forge/commit/0e20efea816c3cc8924db1a4c761b46a5d6b4af2))
* **observability:** harden Forge dashboard telemetry ([#505](https://github.com/cisco-open/forge/issues/505)) ([566286f](https://github.com/cisco-open/forge/commit/566286fb382487761cecb3aa41bd9eb1968d0e22))
* **observability:** stabilize runner usage cluster filters ([#525](https://github.com/cisco-open/forge/issues/525)) ([08d450a](https://github.com/cisco-open/forge/commit/08d450ad27733cf1db0fabf1cd525940f9221d29))

## [4.3.0](https://github.com/cisco-open/forge/compare/v4.2.1...v4.3.0) (2026-07-23)


### Features

* **runners:** allow per-runner Lambda batch tuning ([#493](https://github.com/cisco-open/forge/issues/493)) ([3ae2625](https://github.com/cisco-open/forge/commit/3ae2625c15d842539a4bbf42a1d4b181c4407f38))
* **runners:** allow per-runner queue redrive tuning ([#495](https://github.com/cisco-open/forge/issues/495)) ([89beed4](https://github.com/cisco-open/forge/commit/89beed4c069ecced358dcf7a1ccf5be77699b8fb))

## [4.2.1](https://github.com/cisco-open/forge/compare/v4.2.0...v4.2.1) (2026-07-22)


### Bug Fixes

* **lambda:** prevent recurring deployment plans ([#489](https://github.com/cisco-open/forge/issues/489)) ([0549365](https://github.com/cisco-open/forge/commit/0549365de85f0de8057e14cbc2a11f726c9a081b))

## [4.2.0](https://github.com/cisco-open/forge/compare/v4.1.2...v4.2.0) (2026-07-22)


### Features

* **runners:** expose runner label maps ([#487](https://github.com/cisco-open/forge/issues/487)) ([294adca](https://github.com/cisco-open/forge/commit/294adca9a4886405bd446cf86a2737b484737595))

## [4.1.2](https://github.com/cisco-open/forge/compare/v4.1.1...v4.1.2) (2026-07-21)


### Bug Fixes

* **forge-runners:** make GitHub App webhook updates retryable ([#484](https://github.com/cisco-open/forge/issues/484)) ([e3ab1e3](https://github.com/cisco-open/forge/commit/e3ab1e3b1408d31bfd3913c5f22022d85ac950fb))

## [4.1.1](https://github.com/cisco-open/forge/compare/v4.1.0...v4.1.1) (2026-07-20)


### Bug Fixes

* **splunk-otel:** allow chart version updates ([#481](https://github.com/cisco-open/forge/issues/481)) ([540a15d](https://github.com/cisco-open/forge/commit/540a15d432cc2b3b0b61432db32717d8e6a82ab6))

## [4.1.0](https://github.com/cisco-open/forge/compare/v4.0.5...v4.1.0) (2026-07-16)


### Features

* **helpers:** add dedicated Mac hosts and Config recording ([#475](https://github.com/cisco-open/forge/issues/475)) ([ea10bca](https://github.com/cisco-open/forge/commit/ea10bca806bb2517a826e67394428f2ce097152e))


### Bug Fixes

* **helpers:** add License Manager service role ([#480](https://github.com/cisco-open/forge/issues/480)) ([e3a1fa4](https://github.com/cisco-open/forge/commit/e3a1fa403df3aeeb97330024a4e52291857c6f0c))

## [4.0.5](https://github.com/cisco-open/forge/compare/v4.0.4...v4.0.5) (2026-07-15)


### Bug Fixes

* **dispatcher:** alias reserved result attribute ([#474](https://github.com/cisco-open/forge/issues/474)) ([5573be6](https://github.com/cisco-open/forge/commit/5573be69b33bfdfab719b0173d0380525c0ff6a9))
* **examples:** order shared Splunk config after dispatcher ([#471](https://github.com/cisco-open/forge/issues/471)) ([64642aa](https://github.com/cisco-open/forge/commit/64642aa0c02f9d90807b3a8b9ed88aca3dc59c01))

## [4.0.4](https://github.com/cisco-open/forge/compare/v4.0.3...v4.0.4) (2026-07-13)


### Bug Fixes

* **ec2:** use instance profile for runner job-hooks and make them non-fatal ([#468](https://github.com/cisco-open/forge/issues/468)) ([6054d8c](https://github.com/cisco-open/forge/commit/6054d8cbd5806e580028a681db940cf944f2f38f))

## [4.0.3](https://github.com/cisco-open/forge/compare/v4.0.2...v4.0.3) (2026-07-13)


### Bug Fixes

* **splunk:** fix alert for multiple matches in stuck jobs ([#462](https://github.com/cisco-open/forge/issues/462)) ([fbd16d5](https://github.com/cisco-open/forge/commit/fbd16d5e2cfaaa4ab45f6766b0c754b69763c50f))
* **splunk:** fix query with breaking change in lambda logs ([#460](https://github.com/cisco-open/forge/issues/460)) ([4ae7972](https://github.com/cisco-open/forge/commit/4ae79725bda0ccbd1fc75495ee517ed82d84e9fb))

## [4.0.2](https://github.com/cisco-open/forge/compare/v4.0.1...v4.0.2) (2026-07-09)


### Bug Fixes

* **deps:** update Forge dependency pins ([#453](https://github.com/cisco-open/forge/issues/453)) ([5f34a94](https://github.com/cisco-open/forge/commit/5f34a94c5bb22914afd2bc422b07bb2e59ba2e25))
* **deps:** update uv lockfile automation ([#450](https://github.com/cisco-open/forge/issues/450)) ([c73f596](https://github.com/cisco-open/forge/commit/c73f596aa6ebffc381d07dd9219b54a2fc769048))
* **splunk-aws-billing:** set billing view ARN ([#449](https://github.com/cisco-open/forge/issues/449)) ([43f0123](https://github.com/cisco-open/forge/commit/43f01238962860e1a6332462708c87eaa98bccf5))
* **splunk-billing:** add log group dependencies ([#442](https://github.com/cisco-open/forge/issues/442)) ([b75ab7f](https://github.com/cisco-open/forge/commit/b75ab7f776c15ba532449625902348bfd2bcbb5d))
* **splunk:** suppress AWS billing export drift ([#444](https://github.com/cisco-open/forge/issues/444)) ([993d603](https://github.com/cisco-open/forge/commit/993d60326cde764ec97d1328116eeab9a8cb2a2a))

## [4.0.1](https://github.com/cisco-open/forge/compare/v4.0.0...v4.0.1) (2026-07-06)


### Bug Fixes

* **splunk:** use PyJWT for GitHub app JWTs ([#424](https://github.com/cisco-open/forge/issues/424)) ([26df3a2](https://github.com/cisco-open/forge/commit/26df3a2afac0e799f30374dea27d165c8e53b875))

## [4.0.0](https://github.com/cisco-open/forge/compare/v3.12.0...v4.0.0) (2026-07-05)


### ⚠ BREAKING CHANGES

* Forge module paths were reorganized into platform, infra, integrations, and helpers. Consumers must update module source paths before upgrading.

### Features

* **runner-logs:** enrich splunk fields from metadata sidecar ([#410](https://github.com/cisco-open/forge/issues/410)) ([946c603](https://github.com/cisco-open/forge/commit/946c603ca11cbcf1cc105f66e45cfbf741be917d))
* **splunk:** add EC2 scale-up failure dashboards ([#408](https://github.com/cisco-open/forge/issues/408)) ([3176c90](https://github.com/cisco-open/forge/commit/3176c90de1ab59dc5c06645cb334ea9d4760299b))


### Bug Fixes

* **ci:** remediate zizmor alerts ([#392](https://github.com/cisco-open/forge/issues/392)) ([953403a](https://github.com/cisco-open/forge/commit/953403adec549b8b9632bb2227a7d92fb5896ea7))
* **docs:** hash-pin docs dependencies ([#422](https://github.com/cisco-open/forge/issues/422)) ([733c9e4](https://github.com/cisco-open/forge/commit/733c9e4b3873a68b62f110e82ecaeb398620221c))


### Code Refactoring

* redesign Forge module layout ([#419](https://github.com/cisco-open/forge/issues/419)) ([2791806](https://github.com/cisco-open/forge/commit/2791806731112fa049ddbd5a1bfa4bc5c182d786))

## [3.12.0](https://github.com/cisco-open/forge/compare/v3.11.0...v3.12.0) (2026-07-03)


### Features

* **splunk-o11y:** add Forge impact dynamic variables ([#389](https://github.com/cisco-open/forge/issues/389)) ([ee1bb79](https://github.com/cisco-open/forge/commit/ee1bb792b644c754af515895ac683e260da18e77))

## [3.11.0](https://github.com/cisco-open/forge/compare/v3.10.0...v3.11.0) (2026-07-03)


### Features

* allow Splunk O11y dashboard group naming ([#387](https://github.com/cisco-open/forge/issues/387)) ([2b0e830](https://github.com/cisco-open/forge/commit/2b0e83051a16c24331c63dbacda4783d12ec2ac9))


### Bug Fixes

* enable OpenCost Prometheus source metrics ([#386](https://github.com/cisco-open/forge/issues/386)) ([1abd95f](https://github.com/cisco-open/forge/commit/1abd95f0175ce4598156a291e2699d878589b46a))

## [3.10.0](https://github.com/cisco-open/forge/compare/v3.9.2...v3.10.0) (2026-07-02)


### Features

* add OpenCost O11y dashboard ([#382](https://github.com/cisco-open/forge/issues/382)) ([8be1743](https://github.com/cisco-open/forge/commit/8be17434679ecab24d8a4bb0e74ad50f57ccb191))
* add Splunk OpenCost EKS integration ([#378](https://github.com/cisco-open/forge/issues/378)) ([f9a7726](https://github.com/cisco-open/forge/commit/f9a7726c26f0b26e45b43115b39c8fa284bd11d2))

## [3.9.2](https://github.com/cisco-open/forge/compare/v3.9.1...v3.9.2) (2026-07-01)


### Bug Fixes

* avoid windows hook log contention ([#375](https://github.com/cisco-open/forge/issues/375)) ([0a600cb](https://github.com/cisco-open/forge/commit/0a600cb28f866b2c259e881fb72b363f2346f904))

## [3.9.1](https://github.com/cisco-open/forge/compare/v3.9.0...v3.9.1) (2026-07-01)


### Bug Fixes

* break ec2 runner ami destroy cycle ([#373](https://github.com/cisco-open/forge/issues/373)) ([c599a81](https://github.com/cisco-open/forge/commit/c599a81fee4410d249b89767ff20d741515e5b7c))

## [3.9.0](https://github.com/cisco-open/forge/compare/v3.8.0...v3.9.0) (2026-06-30)


### Features

* skip Splunk redelivery for active runners ([#371](https://github.com/cisco-open/forge/issues/371)) ([06bc409](https://github.com/cisco-open/forge/commit/06bc409721585f52d1f92104a0e543440809a292))

## [3.8.0](https://github.com/cisco-open/forge/compare/v3.7.0...v3.8.0) (2026-06-30)


### Features

* add os-specific runner hooks ([#368](https://github.com/cisco-open/forge/issues/368)) ([0bced26](https://github.com/cisco-open/forge/commit/0bced2647ea1b8f49a818f6b69271fb09bba066a))

## [3.7.0](https://github.com/cisco-open/forge/compare/v3.6.1...v3.7.0) (2026-06-29)


### Features

* **ec2:** add per-OS runner job lifecycle hook templates (osx/windows) ([#364](https://github.com/cisco-open/forge/issues/364)) ([12235c4](https://github.com/cisco-open/forge/commit/12235c4b9e5dd8d0999eba5c416ce8e4f3c644ba))
* enrich Splunk workflow job context ([#362](https://github.com/cisco-open/forge/issues/362)) ([c1804fc](https://github.com/cisco-open/forge/commit/c1804fcf2e1de78cc320ec1d2dec126042c2a8e7))


### Bug Fixes

* add depends on in splunk_otel_collector ([#359](https://github.com/cisco-open/forge/issues/359)) ([51006ed](https://github.com/cisco-open/forge/commit/51006ed14761ccc0b51c5dfa4207bbdcfbb3bd50))
* **splunk-otel-eks:** update otel collector config and versions ([#363](https://github.com/cisco-open/forge/issues/363)) ([43c0ec9](https://github.com/cisco-open/forge/commit/43c0ec9e4e79080fd43ab3cf7ce0feeea2bcc2f6))

## [3.6.1](https://github.com/cisco-open/forge/compare/v3.6.0...v3.6.1) (2026-06-26)


### Bug Fixes

* **eks:** use latest compatible kube-proxy add-on version ([#335](https://github.com/cisco-open/forge/issues/335)) ([71c9123](https://github.com/cisco-open/forge/commit/71c9123f0c92f1ce09c2ca938c463e71bdabe97a))

## [3.6.0](https://github.com/cisco-open/forge/compare/v3.5.0...v3.6.0) (2026-06-24)


### Features

* add stuck workflow job redelivery dispatcher ([#347](https://github.com/cisco-open/forge/issues/347)) ([aceae92](https://github.com/cisco-open/forge/commit/aceae927c11ceef74b6f65c5013247d8f59a33ff))
* configure EC2 dynamic labels per runner ([#350](https://github.com/cisco-open/forge/issues/350)) ([df37c49](https://github.com/cisco-open/forge/commit/df37c499dec4321baf687a0d74cf49f3ff894488))

## [3.5.0](https://github.com/cisco-open/forge/compare/v3.4.0...v3.5.0) (2026-06-22)


### Features

* allow ARC container image overrides ([#340](https://github.com/cisco-open/forge/issues/340)) ([4213039](https://github.com/cisco-open/forge/commit/4213039bf2106609d893f7c996be9e2362f0227c))
