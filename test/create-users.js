const API = "http://localhost:3021/api/v1/";

async function run() {
  const users = [
    {
      username: "admin",
      password: "adminpassword",
      name: "Admin",
      surname: "TJSupply",
      role: "mstw------",
      email: "admin@tjsupply.com",
      gender: "male",
      phone: "0800000000",
      address: "Bangkok"
    },
    {
      username: "Preeya123",
      password: "PreeyaPassword",
      name: "ปรียา",
      surname: "มั่นคง",
      role: "--t-------",
      email: "Preeya@gmail.com",
      gender: "female",
      phone: "0877749769",
      address: "Ayutthaya"
    }
  ];

  for (const u of users) {
    try {
      const res = await fetch(API + "user", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(u)
      });
      const data = await res.json();
      console.log("Create user:", u.username, data);
      if (data && data.data && data.data[0] && data.data[0].ID) {
        const id = data.data[0].ID;
        const appRes = await fetch(API + "user/approve/" + id, { method: "PATCH" });
        console.log("Approved user:", u.username, await appRes.json());
      }
    } catch (e) {
      console.error(e);
    }
  }
}

run();
