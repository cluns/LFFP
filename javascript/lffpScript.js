	// create the module and name it lffpApp
	var lffpApp = angular.module('lffpApp', ['ngRoute','ngCookies']);

	// configure our routes
	lffpApp.config(function($routeProvider) {
		$routeProvider

            // route for the home page
            .when('/', {
                    templateUrl : 'pages/homePage.html',
                    controller  : 'mainController'
            })
            .when('/pickSheets', {
                    templateUrl : 'pages/pickSheet.html',
                    controller  : 'pickSheetsController'
                    //cache : false
            })
            .when('/pickSummaries', {
                    templateUrl : 'pages/picksSummaryPage.html',
                    controller  : 'picksSummaryController'
            })
            .when('/weeklyStandings', {
                    templateUrl : 'pages/weeklyStandingsPage.html',
                    controller  : 'weeklyStandingsController'
            })
            .when('/overallStandings', {
                    templateUrl : 'pages/overallStandings.html',
                    controller  : 'overallStandingsController'
            })
            .when('/comments', {
                    templateUrl : 'comments.htm',
                    controller  : 'commentsController'
            })
            .when('/history', {
                    templateUrl : 'history.htm',
                    controller  : 'historyController'
            })
            .when('/logon', {
                    templateUrl : 'pages/logonPage.html',
                    controller  : 'logonController'
            })
            .when('/logoff', {
                    templateUrl : 'pages/logoffPage.html',
                    controller  : 'logoffController'
            })
            .when('/welcomePage', {
                    templateUrl : 'pages/welcomePage.html',
                    controller  : 'welcomeController'
            })
            .when('/picksConfirm', {
                    templateUrl : 'pages/picksConfirmPage.html',
                    controller  : 'picksConfirmController'
            })
            .when('/createWeeklySchedule', {
                    templateUrl : 'pages/createWeeklySchedulePage.html',
                    controller  : 'createWeeklyScheduleController'
            })
            .when('/updateWeeklyScores', {
                    templateUrl : 'pages/updateWeeklyScoresPage.html',
                    controller  : 'updateWeeklyScoresController'
            })
            .when('/updateOverallStandings', {
                    templateUrl : 'pages/updateOverallStandingsPage.html',
                    controller  : 'updateOverallStandingsController'
            });
            

	});
        
        lffpApp.controller('mainController', function($scope, $http, $cookies, $rootScope, $route) {
            $rootScope.pageTitle = 'LFFP Online';
            $rootScope.homeActive = 'active';
            $rootScope.standingsActive = '';
            $rootScope.commentsActive = '';
            $rootScope.historyActive = '';
            $rootScope.logonActive = '';
            $rootScope.weeklyStandingsActive = '';
            $rootScope.picksSummaryActive = '';
            $rootScope.pickSheetsActive = '';

            if (!$cookies['lffpUserName']) 
            {
                $rootScope.showLogon = "true";
                $rootScope.showLogoff = "false";
            }
            else
            {
                $rootScope.showLogon = "false";
                $rootScope.showLogoff = "true";
                if($cookies['lffpUserRole'] === "Admin")
                {
                    $rootScope.showAdminMenu = "true";
                }
                else
                {
                    $rootScope.showAdminMenu = "false";
                }
            }
            
            $scope.getPickSheet = function(weekNumber) {                
                $route.reload();
                $scope.weekNumber = weekNumber;
                
                //$scope.pickSheetFormInfo = {};

//                $http.post("ajax/getPlayerNames.php").success(function(data){
//                    $scope.playerNames = data;
//                    //console.log(data);
//                    });                
                
                $http.post("ajax/getPickSheetData.php?WeekNumber="+weekNumber).success(function(data){
                    //console.log(data);
                    if(data.length > 0)
                    {   
                        $scope.sheetInfo = data[0];                        
                        $scope.totalPoints = data[1];
                        $scope.totalGames = data[2];
                    }
                    else
                    {
                        $scope.systemError = "System error while retrieving schedule.";                        
                    }
                });
            };

            $scope.getStandings = function(weekNumber) {

                var loggedIn = false;

                if ($cookies['lffpUserName']) 
                {
                    loggedIn = true;
                }
                $scope.userLoggedIn = loggedIn;
                $scope.weekNumber = weekNumber;

                if($cookies['lffpUserName'])
                {
                    $scope.activeUserName = $cookies['lffpUserName'];
                }
                
                var emptyArray = {};

                $http.post("ajax/getWeeklyWins.php?WeekNumber="+weekNumber+"&loggedIn="+loggedIn+"&userName="+$cookies['lffpUserName']).success(function(data){
                    if(data.length > 0)
                    {                            
                        $scope.lastUpdated = data[0][0].lastUpdated;
                        $scope.winData = data[0];
                        $scope.lossData = data[1];                        
                        
                        if(loggedIn)
                        {
                            $scope.pickSummary = data[2];
                            $scope.winnersArray = data[3];
                            $scope.redPickTeams = data[4];
                        }
                        else
                        {
                            $scope.pickSummary = "";
                            $scope.winnersArray = emptyArray;
                            $scope.redPickTeams = emptyArray;
                        }
                    }
                    else
                    {
                        $scope.winData = "";
                        $scope.lossData = "";
                        $scope.pickSummary = "";
                        $scope.winnersArray = emptyArray;
                        $scope.redPickTeams = emptyArray;
                    }
                });
            };
            
            $scope.getClass = function (person) {
                return {
                    info: person === $cookies['lffpUserName']
                };
            };
            
            $scope.getWinnerClass = function (team, winnerArray, redPickTeams) 
            {
                var found = false;
                
                if(team === $cookies['lffpUserName'])
                {
                    return {
                    info: team === $cookies['lffpUserName']
                    };
                }
                for (var i = 0; i < winnerArray.length; i++) 
                {
                    if(winnerArray[i] === team.substring(0,3))
                    {
                        if(redPickTeams.length > 0)
                        {
                            for (var m = 0; m < redPickTeams.length; m++)
                            {
                                if(winnerArray[i] === redPickTeams[m])
                                {
                                    found = true;
                                }
                            }
                        }
                        if(found)
                        {
                            return {
                            redpick: winnerArray[i] === team.substring(0,3)
                            };
                        }
                        else
                        {
                           return {
                            success: winnerArray[i] === team.substring(0,3)
                            }; 
                        }                        
                    }
                }
            };
            
            
            $scope.getPicksSummary = function(weekNumber) {
            //console.log($scope.loginFormInfo);
                var loggedIn = false;
                var emptyArray = {};

                if ($cookies['lffpUserName']) 
                {
                    loggedIn = true;
                }
                $scope.userLoggedIn = loggedIn;
                $scope.weekNumber = weekNumber;

                if($cookies['lffpUserName'])
                {
                    $scope.activeUserName = $cookies['lffpUserName'];
                }


                $http.post("ajax/getPicksSummary.php?WeekNumber="+weekNumber+"&loggedIn="+loggedIn+"&userName="+$cookies['lffpUserName']).success(function(data){
                    if(data.length > 0)
                    {                            
                        if(loggedIn)
                        {
                            $scope.pickSummary = data[0];
                            $scope.winnersArray = data[1];
                            $scope.redPickTeams = data[2];
                        }
                        else
                        {
                            $scope.pickSummary = "";
                            $scope.winnersArray = emptyArray;
                            $scope.redPickTeams = emptyArray;
                        }
                    }
                    else
                    {
                        $scope.pickSummary = "";
                        $scope.winnersArray = emptyArray;
                        $scope.redPickTeams = emptyArray;
                    }
                });
            };
            
            $scope.updateWeeklyScores = function(weekNumber) {
                //$route.reload();
                $scope.weekNumber = weekNumber;
                //$scope.updateWeeklyPicksForm = {};
                //$scope.pickSheetFormInfo = {};

//                $http.post("ajax/getPlayerNames.php").success(function(data){
//                    $scope.playerNames = data;
//                    //console.log(data);
//                    });                
                
                $http.post("ajax/getWeeklyScoresData.php?WeekNumber="+weekNumber).success(function(data){
                    //console.log(data);
                    if(data.length > 0)
                    {   
                        //$scope.winners = (data[0].length == 0?"":data[0]);                        
                        $scope.sheetInfo = data[1];
                        //$scope.updateWeeklyPicksForm = {"winnerGame":{"11":"TIE","12":"DAL","13":"IND","15":"WAS"}};
                        $scope.updateWeeklyPicksForm = {"winnerGame":data[0]};
//                        for (var i=1; i<=data[0].length; i++) 
//                        {
//                            if(data[0][i].team1CheckedValue === "Checked")
//                            {
//                                $scope.updateWeeklyPicksForm.winnerGame[i] = data[0][i].team1Name;
//                                //i = 17;
//                            }
//                            if(data[0][i].team2CheckedValue === "Checked")
//                            {
//                                $scope.updateWeeklyPicksForm.winnerGame[i] = data[0][i].team2Name;
//                                //i = 17;
//                            }
//                            if(data[0][i].tieCheckedValue === "Checked")
//                            {
//                                $scope.updateWeeklyPicksForm.winnerGame[i] = data[0][i].tieName;
//                                //i = 17;
//                            }
//                        }                        
                    }
                    else
                    {
                        $scope.systemError = "System error while retrieving schedule.";                        
                    }
                });
            };            
            
	});

	// create the controller and inject Angular's $scope
	lffpApp.controller('overallStandingsController', function($scope,$http, $cookies, $rootScope) {
            getItems();
            function getItems() {
            $http.post("ajax/angularOverallStandingPHP.php").success(function(data){
                $scope.items = data;
                });                
            };
            $rootScope.pageTitle = 'LFFP Overall Standings';
            $rootScope.homeActive = '';
            $rootScope.standingsActive = 'active';
            $rootScope.commentsActive = '';
            $rootScope.historyActive = '';
            $rootScope.logonActive = '';
            $rootScope.weeklyStandingsActive = '';
            $rootScope.picksSummaryActive = '';
            $rootScope.pickSheetsActive = '';
            
            if (!$cookies['lffpUserName']) 
            {
                $rootScope.showLogon = "true";
                $rootScope.showLogoff = "false";
            }
            else
            {
                $rootScope.showLogon = "false";
                $rootScope.showLogoff = "true";
            }
        });
        
        lffpApp.controller('logonController', function($scope,$http, $location,$cookies, $rootScope) {
            getPlayerNames();
            function getPlayerNames() {
                $http.post("ajax/getPlayerNames.php").success(function(data){
                    $scope.playerNames = data;
                    //console.log(data);
                    });                
            };
            
            $scope.loginFormInfo = {};
            
            //function logon() {
            $scope.loginUser = function() {
                //console.log($scope.loginFormInfo);
                var haveData = true;
                $scope.nameRequired = '';
                $scope.passwordRequired = '';
                $scope.loggedIn = '';
                $scope.userRole = '';
                $scope.invalidPassword = '';                

                if (!$scope.loginFormInfo.userName) {
                  $scope.nameRequired = 'Name Required';
                  haveData = false;
                }
                if (!$scope.loginFormInfo.password) {
                  $scope.passwordRequired = 'Password Required';
                  haveData = false;
                }
                if (haveData) {
                    //$http.post("ajax/logon.php?userName="+$scope.loginFormInfo.userName+"&password="+$scope.loginFormInfo.password).success(function(data){
                    $http.post("ajax/logon.php",$scope.loginFormInfo).success(function(data){    
                        if(data.length > 0)
                        {
                            $scope.loggedIn = "Yes";
                            $scope.userRole = data[0];
                            $location.path('welcomePage');
                            // Setting cookie values
//                            $cookies.put('lffpUserName', $scope.loginFormInfo.userName);
//                            $cookies.put('lffpUserRole', data[0]);
                            $cookies.lffpUserName = $scope.loginFormInfo.userName;
                            $cookies.lffpUserRole = data[0];
                        }
                        else
                        {
                            $scope.invalidPassword = "Invalid Password.  Please try again.";
                        }
                    //console.log(data);
                    });
                }
            };
                        
            $rootScope.pageTitle = 'LFFP Logon Page';
            $rootScope.homeActive = '';
            $rootScope.standingsActive = '';
            $rootScope.commentsActive = '';
            $rootScope.historyActive = '';
            $rootScope.logonActive = 'active';
            $rootScope.weeklyStandingsActive = '';
            $rootScope.picksSummaryActive = '';
            $rootScope.pickSheetsActive = '';
            
            if (!$cookies['lffpUserName']) 
            {
                $rootScope.showLogon = "true";
                $rootScope.showLogoff = "false";
            }
            else
            {
                $rootScope.showLogon = "false";
                $rootScope.showLogoff = "true";
                
                if($cookies['lffpUserRole'] === "Admin")
                {
                    $rootScope.showAdminMenu = "true";
                }
                else
                {
                    $rootScope.showAdminMenu = "false";
                }
            }
            
            //$scope.lffpUserName = $cookies['lffpUserName'];
        });
        
        lffpApp.controller('commentsController', function( $cookies, $rootScope) {
            $rootScope.pageTitle = 'LFFP Comments';
            $rootScope.homeActive = '';
            $rootScope.standingsActive = '';
            $rootScope.commentsActive = 'active';
            $rootScope.historyActive = '';
            $rootScope.logonActive = '';
            $rootScope.weeklyStandingsActive = '';
            $rootScope.picksSummaryActive = '';
            $rootScope.pickSheetsActive = '';
	});
//
        lffpApp.controller('historyController', function( $cookies, $rootScope) {
            $rootScope.pageTitle = 'LFFP History';
            $rootScope.homeActive = '';
            $rootScope.standingsActive = '';
            $rootScope.commentsActive = '';
            $rootScope.historyActive = 'active';
            $rootScope.logonActive = '';
            $rootScope.weeklyStandingsActive = '';
            $rootScope.picksSummaryActive = '';
            $rootScope.pickSheetsActive = '';
     	});
        
        lffpApp.controller('welcomeController', function($scope, $cookies, $rootScope) {      
            $rootScope.pageTitle = 'LFFP Welcome Page';
            $rootScope.homeActive = '';
            $rootScope.standingsActive = '';
            $rootScope.commentsActive = '';
            $rootScope.historyActive = '';
            $rootScope.logonActive = '';
            $rootScope.weeklyStandingsActive = '';
            $rootScope.picksSummaryActive = '';
            $rootScope.pickSheetsActive = '';
//            
            if (!$cookies['lffpUserName']) 
            {
                $rootScope.showLogon = "true";
                $rootScope.showLogoff = "false";
            }
            else
            {
                $rootScope.showLogon = "false";
                $rootScope.showLogoff = "true";
                
                if($cookies['lffpUserRole'] === "Admin")
                {
                    $rootScope.showAdminMenu = "true";
                }
                else
                {
                    $rootScope.showAdminMenu = "false";
                }
            }
            // Retrieving a cookie

            $scope.lffpUserName = $cookies['lffpUserName'];
            //$scope.lffpUserRole = $cookies['lffpUserRole'];
        });
        
        lffpApp.controller('logoffController', function($scope, $cookies, $rootScope) {      
            $rootScope.pageTitle = 'LFFP Logoff Page';
            $rootScope.homeActive = '';
            $rootScope.standingsActive = '';
            $rootScope.commentsActive = '';
            $rootScope.historyActive = '';
            $rootScope.logonActive = '';
            $rootScope.weeklyStandingsActive = '';
            $rootScope.picksSummaryActive = '';
            $rootScope.pickSheetsActive = '';

            // Retrieving a cookie
            $scope.lffpUserName = $cookies['lffpUserName'];
            
            delete $cookies['lffpUserName'];
            
            if (!$cookies['lffpUserName']) 
            {
                $rootScope.showLogon = "true";
                $rootScope.showLogoff = "false";
                $rootScope.showAdminMenu = "false";
            }
            else
            {
                $rootScope.showLogon = "false";
                $rootScope.showLogoff = "true";
            }
        });
        
        lffpApp.controller('pickSheetsController', function($scope, $location, $cookies, $http, $rootScope) {      
            $rootScope.pageTitle = 'LFFP Pick Sheet Page';
            $rootScope.homeActive = '';
            $rootScope.standingsActive = '';
            $rootScope.commentsActive = '';
            $rootScope.historyActive = '';
            $rootScope.logonActive = '';
            $rootScope.weeklyStandingsActive = '';
            $rootScope.picksSummaryActive = '';
            $rootScope.pickSheetsActive = 'active';
            
            resetPage();            
            function resetPage() {
                $scope.pickSheetFormInfo = {};
                $scope.playerNameRequired = '';
                $scope.systemError = '';
                $scope.totalPointsError = '';
                $scope.gameSelectionRequired = '';
                $scope.playerEntryExists = '';
            };
            
            getPlayerNames();
            function getPlayerNames() {
                $http.post("ajax/getPlayerNames.php").success(function(data){
                    $scope.playerNames = data;
                    //console.log(data);
                    });                
            };
            
            $scope.checkIfEntryExists = function() {
                $scope.pickSheetFormInfo.weekNumber = $scope.weekNumber;
                $scope.playerNameRequired = '';
                $http.post("ajax/checkPicksExist.php",$scope.pickSheetFormInfo).success(function(data)
                {    
                    if(data.length > 0)
                    {
                        $scope.playerEntryExists = data[0];
                        $scope.pickSheetFormInfo.userName = '';
                    }
                    else
                    {
                        $scope.playerEntryExists = '';
                    }
                });
            };
            //$scope.pickSheetFormInfo = {};
            
            //function logon() {
            $scope.reset = function() {
                //console.log($scope.loginFormInfo);
                $scope.pickSheetFormInfo = {};
                $scope.playerNameRequired = '';
                $scope.systemError = '';
                $scope.totalPointsError = '';
                $scope.gameSelectionRequired = '';
                $scope.playerEntryExists = '';
            };
            
            $scope.submitPickSheet = function() {
                //console.log($scope.loginFormInfo);
                var validData = true;
                $scope.playerNameRequired = '';
                $scope.systemError = '';
                $scope.totalPointsError = '';
                $scope.gameSelectionRequired = '';
                //$scope.game1Winner = $scope.pickSheetFormInfo.game[1];

                if (!$scope.pickSheetFormInfo.userName) {
                  $scope.playerNameRequired = 'Player Name Required';
                  $scope.playerEntryExists = '';
                  validData = false;
                }
                if(validData)
                {   //Test for valid point values .
                    if(!checkPointValues($scope.pickSheetFormInfo, $scope.totalGames))
                    {
                            //alert("Please check your numbers.  Your point total must equal " + $scope.totalPoints + ".");
                        $scope.totalPointsError = "Please check your point values.  Each game's point value must be greater than 0 and less than or equal to  " + $scope.totalGames + ".";
                        $scope.playerEntryExists = '';
                        validData = false;
                    }                
                }
                if(validData)
                {   //Test for point total.
                    if(!checkPointTotal($scope.pickSheetFormInfo, $scope.totalPoints))
                    {
                            //alert("Please check your numbers.  Your point total must equal " + $scope.totalPoints + ".");
                        $scope.totalPointsError = "Please check your numbers.  Your point total must equal " + $scope.totalPoints + ".";
                        $scope.playerEntryExists = '';
                        validData = false;
                    }                
                }
                if(validData)
                {   //Test for duplicates.
                    if(hasDuplicates($scope.pickSheetFormInfo, $scope.totalGames))
                    {
                            //alert("Please check your numbers.  Your point total must equal " + $scope.totalPoints + ".");
                        $scope.totalPointsError = "Please check your point values.  You have a duplicate entry";
                        $scope.playerEntryExists = '';
                        validData = false;
                    }                
                }                
                if(validData)
                {   //Test for point total.
                    if(!checkGameSelections($scope.pickSheetFormInfo, $scope.totalGames))
                    {
                            //alert("You must select a winner for every game.");
                        $scope.gameSelectionRequired = "You must select a winner for every game."; 
                        $scope.playerEntryExists = '';
                        validData = false;
                    }                
                }
                
                if (validData) 
                {
                    $scope.pickSheetFormInfo.weekNumber = $scope.weekNumber;
                    $scope.pickSheetFormInfo.totalGames = $scope.totalGames;
                    $http.post("ajax/submitPicks.php",$scope.pickSheetFormInfo).success(function(data){
                        if(data.length > 0)
                        {                            
//                            var arr = [];
//                            //arr = data[0];
//                            for(i=0; i<data[0].length; i++)
//                            {
//                               arr[i] = data[0][i]; 
//                            }
//                            $cookies['pickConfirmData'] = arr;
                            $cookies.pickConfirmData = data[0];
                            $cookies.timeStamp = data[1];
                            //$rootScope.picksInfo = data[0];
                            $location.path('picksConfirm');
                        }
                        else
                        {
                            $scope.systemError = "System Error.  Please try again.";
                        }
                    //console.log(data);
                    });
                }
                
                function checkPointValues(form, totalGames)
                {
                    if(form.points)
                    {
                        for(i=1; i<= totalGames ;i++)
                        {
                            if(parseInt(form.points[i]) > 0 && parseInt(form.points[i]) <= totalGames)
                            {
                                // do nothing, value is good
                            }
                            else
                            {
                                return(false);
                            }
                        }
                        return(true);
                    }
                    else
                    {
                        return(false);
                    }
                };

                function checkPointTotal(form, totalPoints)
                {
                    var total = 0;
                    //alert("I'm in check Point Total Method.");
                    if(form.points)
                    {
                        for(i=1; i<= 16 ;i++)
                        {
                            //if(typeof form.points[i] !== 'undefined')
                            if(angular.isDefined(form.points[i]))
                            {
                                total = total + parseInt(form.points[i]);                 
                            }
                        }
                    }

                    if(total == parseInt(totalPoints))
                    {
                    return(true);
                    }
                    else
                    {
                      return (false);
                    }
                };
                
                function hasDuplicates(form, totalGames) 
                {
                    var valuesSoFar = [];
                    for(i=1; i <= totalGames; i++)
                    {
                        var value = form.points[i];
                        if (valuesSoFar.indexOf(value) !== -1) 
                        {
                            return true;
                        }
                        valuesSoFar.push(value);
                    }
                    return false;
                }
                
                function checkGameSelections(form, totalGames)
                {
                    var gamesPicked = 0;
                    //alert("I'm in check Point Total Method.");
                    if(form.game)
                    {
                        for(i=1; i<= 16 ;i++)
                        {
                            //if(typeof form.game[i] !== 'undefined')
                            if (angular.isDefined(form.game[i]))
                            {
                                gamesPicked = gamesPicked + 1;                 
                            }
                        }
                    }

                    if(gamesPicked == totalGames)
                    {
                        return(true);
                    }
                    else
                    {
                      return (false);
                    }
                };
            };            
        });        
        lffpApp.controller('weeklyStandingsController', function($scope,  $cookies, $rootScope) {      
            $rootScope.pageTitle = 'LFFP Weekly Standings Page';
            $rootScope.homeActive = '';
            $rootScope.standingsActive = '';
            $rootScope.commentsActive = '';
            $rootScope.historyActive = '';
            $rootScope.logonActive = '';
            $rootScope.weeklyStandingsActive = 'active';
            $rootScope.picksSummaryActive = '';
            $rootScope.pickSheetsActive = '';
        });        
        lffpApp.controller('picksSummaryController', function($scope,  $cookies, $rootScope) {      
            $rootScope.pageTitle = 'LFFP Pick Summaries Page';
            $rootScope.homeActive = '';
            $rootScope.standingsActive = '';
            $rootScope.commentsActive = '';
            $rootScope.historyActive = '';
            $rootScope.logonActive = '';
            $rootScope.weeklyStandingsActive = '';
            $rootScope.picksSummaryActive = 'active';
            $rootScope.pickSheetsActive = '';
        });
        lffpApp.controller('picksConfirmController', function($scope, $cookies, $rootScope) {      
            $rootScope.pageTitle = 'LFFP Picks Confirmation Page';
            $rootScope.homeActive = '';
            $rootScope.standingsActive = '';
            $rootScope.commentsActive = '';
            $rootScope.historyActive = '';
            $rootScope.logonActive = '';
            $rootScope.weeklyStandingsActive = '';
            $rootScope.picksSummaryActive = '';
            $rootScope.pickSheetsActive = '';
//            
            if (!$cookies['lffpUserName']) 
            {
                $rootScope.showLogon = "true";
                $rootScope.showLogoff = "false";
            }
            else
            {
                $rootScope.showLogon = "false";
                $rootScope.showLogoff = "true";
            }
            
            // Retrieving a cookie
            var pickInfo = $cookies['pickConfirmData'].split(',');
            //var pickInfo = firstValue.split('#');
            $scope.picksInfo = pickInfo;
            $scope.timeStamp = $cookies.timeStamp;
            
        });
        lffpApp.controller('createWeeklyScheduleController', function($scope, $rootScope, $http) {      
            $rootScope.pageTitle = 'LFFP Create Weekly Schedule Page';
            
            
            setWeekNumbersArray();
            function setWeekNumbersArray() {
                var numbers = [];
                for (var i=1; i<19; i++) 
                {
                    numbers.push(i);
                }                
                $scope.weeksArray = numbers;
            };
            
            setNumbersArray();
            function setNumbersArray() {
                var numbers = [];
                for (var i=1; i<17; i++) 
                {
                    numbers.push(i);
                }                
                $scope.numbers = numbers;
            };
            
            getTeamData();
            function getTeamData() {
                $http.post("ajax/getWeeklyScheduleData.php").success(function(data){
                    $scope.teamsArray = data;
                });                
            };
            
            $scope.submitWeeklySchedule = function() {
                //console.log($scope.weekEntryFormInfo);
                $scope.systemError = '';
                $scope.successMessage = '';
                
                $http.post("ajax/submitWeeklySchedule.php",$scope.weekEntryFormInfo).success(function(data){
                    if(data.length > 0)
                    {                            
                        $scope.successMessage = data[0];
                    }
                    else
                    {
                        $scope.systemError = "System Error.  Please try again.";
                    }
                });
            };
            
            resetSheet();            
            function resetSheet() {
                $scope.successMessage = '';                
                $scope.weekEntryFormInfo = {};
                
            };
            
            $scope.reset = function() {
                //console.log($scope.loginFormInfo);
                $scope.weekEntryFormInfo = {};
                $scope.successMessage = '';
            };
        });
        lffpApp.controller('updateWeeklyScoresController', function($scope, $rootScope, $http) {      
            $rootScope.pageTitle = 'LFFP Update Weekly Scores Page';
            
//            resetPage();            
//            function resetPage() {
//                $scope.updateWeeklyPicksForm = {};
//            };
//                        
            $scope.submitWeeklyResults = function() {
                $scope.updateWeeklyPicksForm.weekNumber = $scope.weekNumber;
                $http.post("ajax/updateWeeklyScores.php",$scope.updateWeeklyPicksForm).success(function(data){
                    if(data.length > 0)
                    {                            
                        $scope.successMessage = data[0];
                    }
                    else
                    {
                        $scope.systemError = "System Error.  Please try again.";
                    }
                //console.log(data);
                });
            };
//            
//            resetSheet();            
//            function resetSheet() {
//                $scope.weekEntryFormInfo = {};
//                $scope.successMessage = '';
//            };
        });
        lffpApp.controller('updateOverallStandingsController', function($scope, $rootScope, $http) {      
            $rootScope.pageTitle = 'LFFP Update Overall Standings Page';
            $scope.overallStandingsInfoForm = {};
            //var fieldKey = "";
            getTeamData();
            function getTeamData() {
                $http.post("ajax/getOverallStandingsData.php").success(function(data){
                    $scope.overallStandingsInfo = data[0];
                    $scope.year = data[0][1].year;
                    $scope.overallStandingsInfoForm = data[0];
                    //$scope.overallStandingsInfoForm.year = data[0][1].year;
//                    for (var i=0; i<data[0].length; i++) 
//                    {
//                        fieldKey = data[0][i].fieldKey;
//                        $scope.overallStandingsInfoForm.name[fieldKey] = fieldKey;
//                        $scope.overallStandingsInfoForm.points[fieldKey] = data[0][i].points;
//                        $scope.overallStandingsInfoForm.TB1[fieldKey] = data[0][i].tb1;
//                        $scope.overallStandingsInfoForm.TB2[fieldKey] = data[0][i].tb2;
//                    }       
                });                
            };
            
            $scope.submitOverallStandings = function() {
                //console.log($scope.weekEntryFormInfo);
                $scope.systemError = '';
                $scope.successMessage = '';
                
                $http.post("ajax/updateOverallStandings.php",$scope.overallStandingsInfoForm).success(function(data){
                    if(data.length > 0)
                    {                            
                        $scope.successMessage = data[0];
                    }
                    else
                    {
                        $scope.systemError = "System Error.  Please try again.";
                    }
                });
            };
//            
//            resetSheet();            
//            function resetSheet() {
//                $scope.weekEntryFormInfo = {};
//                $scope.successMessage = '';
//            };
        });
        
        