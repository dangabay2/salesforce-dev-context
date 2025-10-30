List<Account> accts = new List<Account>();
for(Integer i=1;i<=10;i++){
  accts.add(new Account(Name='Seed '+i, AnnualRevenue=10000*i, Rating='Hot'));
}
insert accts;
System.debug('Seeded '+accts.size()+' accounts.');
