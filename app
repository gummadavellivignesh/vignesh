<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Wellness Platform</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <style>
    body { background: #f8f9fa; }
    .card { box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
    .navbar { margin-bottom: 30px; }
  </style>
</head>
<body>
  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
      <a class="navbar-brand" href="#">Wellness Platform</a>
      <div>
        <a class="btn btn-light" href="#dashboard">Dashboard</a>
      </div>
    </div>
  </nav>

  <!-- Check-in Form -->
  <div class="container mb-5">
    <div class="card p-4">
      <h2 class="mb-4 text-center">Daily Wellness Check-in</h2>
      <form id="checkinForm">
        <label class="form-label">How are you feeling today?</label>
        <select id="mood" class="form-select mb-3" required>
          <option value="Happy">😊 Happy</option>
          <option value="Okay">😐 Okay</option>
          <option value="Sad">😔 Sad</option>
          <option value="Stressed">😫 Stressed</option>
        </select>

        <label class="form-label">Any notes?</label>
        <textarea id="note" class="form-control mb-3" placeholder="Write about your day..."></textarea>

        <button type="submit" class="btn btn-primary w-100">Submit Check-in</button>
      </form>
    </div>
  </div>

  <!-- Dashboard -->
  <div class="container" id="dashboard">
    <div class="row">
      <div class="col-md-8">
        <div class="card p-4 mb-4">
          <h3 class="mb-3">Mood Trends</h3>
          <canvas id="moodChart" height="100"></canvas>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card p-4 mb-4">
          <h3 class="mb-3">Check-in History</h3>
          <table class="table table-striped">
            <thead>
              <tr>
                <th>Date</th>
                <th>Mood</th>
                <th>Note</th>
              </tr>
            </thead>
            <tbody id="historyTable"></tbody>
          </table>
        </div>
      </div>
    </div>
  </div>

  <!-- Script -->
  <script>
    const form = document.getElementById("checkinForm");
    const historyTable = document.getElementById("historyTable");
    const ctx = document.getElementById("moodChart").getContext("2d");

    let moodData = { Happy: 0, Okay: 0, Sad: 0, Stressed: 0 };
    let chart = new Chart(ctx, {
      type: "bar",
      data: {
        labels: Object.keys(moodData),
        datasets: [{
          label: "Mood Count",
          data: Object.values(moodData),
          backgroundColor: ["#28a745", "#ffc107", "#dc3545", "#6f42c1"]
        }]
      },
      options: { responsive: true, scales: { y: { beginAtZero: true } } }
    });

    form.addEventListener("submit", function(e) {
      e.preventDefault();
      const mood = document.getElementById("mood").value;
      const note = document.getElementById("note").value;
      const date = new Date().toLocaleString();

      // Update history table
      const row = `<tr><td>${date}</td><td>${mood}</td><td>${note}</td></tr>`;
      historyTable.innerHTML = row + historyTable.innerHTML;

      // Update chart
      moodData[mood]++;
      chart.data.datasets[0].data = Object.values(moodData);
      chart.update();

      // Reset form
      form.reset();
    });
  </script>
</body>
</html>
