import 'package:flutter/material.dart';
import 'package:html/parser.dart' as htmlParser;
import 'package:html/dom.dart' as htmlDom;
import 'package:intl/intl.dart';
import 'package:untitled/BabarAzam.dart';
import 'package:untitled/FirstScreen.dart';
import 'package:untitled/Format/test.dart';

class T20 extends StatefulWidget {
  const T20({super.key});

  @override
  State<T20> createState() => _T20State();
}

class _T20State extends State<T20> {
  List<Map<String, String>> scoreData = [];
  bool loading = true;
  bool notTapped = true;

  @override
  void initState() {
    super.initState();
    fetchHTMLData();
    Future.delayed(Duration(milliseconds: 1500),(){
      setState(() {
        loading = false;
      });
    });

  }

  Future<void> fetchHTMLData() async {
    String htmlContent =  ''' 
    <div class="pnl650M" style="width:630px; padding:5px 9px 5px 9px;">
<form action="" style="margin:0px; padding:0px;">
 <div class="srstabHldr" style="width:630px;font-size:11px;margin-bottom:5px;">
 	<ul id="statsTab" class="gryTab">

  <li class="">
   <a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=innings">Tests (2016/17 - 2023/24)</a>
  </li>
  <li class="">
   <a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=innings">ODIs (2015 - 2023/24)</a>
  </li>
  <li class="current">
   <a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=innings">T20Is (2016 - 2023)</a>
  </li>
</ul>
    <select name="classselect" class="guruDropdown" size="1" onchange="javascript:location=this.form.classselect.options[this.form.classselect.selectedIndex].value;" style="vertical-align: middle">
     <option value="" selected="">- other -</option>
     <option value="/ci/engine/player/348144.html?class=11;template=results;type=allround;view=innings">All Test/ODI/T20I</option>
     <option value="/ci/engine/player/348144.html?class=21;template=results;type=allround;view=innings">Youth ODIs</option>
     <option value="/ci/engine/player/348144.html?class=22;template=results;type=allround;view=innings">Youth T20Is</option>
    </select>
	</div>
</form>
<table class="engineTable" style="margin:0px;">

 <tbody><tr class="data2">
  <td class="left">
   <b>Records type</b>&nbsp;all-round analysis
[<a href="javascript:void(0)" onmouseover="menuLayers.show('engine-dd-type', event); window.status='change type'; return true" onmouseout="menuLayers.hide()">change type</a>]

  </td>
 </tr>
 <tr class="data2">
  <td class="left">
   <b>View</b>&nbsp;innings by innings list
[<a href="javascript:void(0)" onmouseout="menuLayers.hide()" onmouseover="menuLayers.show('engine-dd-view', event); window.status='change view'; return true">change view</a>]

  </td>
 </tr>
 <tr class="data2">
  <td class="left">
   <b>Ordered by</b>&nbsp;start date (ascending)

  </td>
 </tr></tbody></table>
<table class="engineTable" style="margin-top:0px;margin-bottom:5px;">
 <tbody><tr class="data2">
  <td>
<a href="/ci/engine/player/348144.html?class=3;type=allround;view=innings"><img src="http://i.imgci.com/espncricinfo/dblBakArwB.gif" width="9" height="7" border="0" style="vertical-align: bottom; margin: 0px 7px 3px 0px;" alt="">Return to query menu</a><br><a href="/ci/engine/player/348144.html?class=3;type=allround"><img src="http://i.imgci.com/espncricinfo/dblBakArwW.gif" width="9" height="7" border="0" style="vertical-align: bottom; margin: 0px 7px 3px 0px;" alt="">Cleared query menu</a><br>  </td>
 </tr>
</tbody></table>

<table class="engineTable">
<caption>Career averages</caption>
<thead>
 <tr class="head">
  <th class="left" nowrap=""></th>
  <th title="playing span" class="left" nowrap="">Span</th>
  <th title="matches played" nowrap="">Mat</th>
  <th title="runs scored" nowrap="">Runs</th>
  <th title="highest innings score" class="padAst" nowrap="">HS</th>
  <th title="batting average" nowrap="">Bat Av</th>
  <th title="hundreds scored" nowrap="">100</th>
  <th title="wickets taken" nowrap="">Wkts</th>
  <th title="best bowling in an innings" nowrap="">BBI</th>
  <th title="bowling average" nowrap="">Bowl Av</th>
  <th title="five wickets in an inns" nowrap="">5</th>
  <th title="catches taken" nowrap="">Ct</th>
  <th title="stumpings made" nowrap="">St</th>
  <th title="batting - bowling average" nowrap="">Ave Diff</th>
  <th></th>
 </tr>
</thead>
<tbody>
 <tr class="data1">
  <td class="left">overall</td>
  <td class="left" nowrap="nowrap">2016-2023</td>
  <td>104</td>
  <td>3485</td>
  <td class="padAst">122</td>
  <td>41.48</td>
  <td>3</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td class="padDp2" nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>42</td>
  <td>0</td>
  <td class="padDp2" nowrap="nowrap">-</td>
  <td style="white-space: nowrap;"><a href="/ci/content/player/348144.html" title="view the player profile">Profile</a></td>
 </tr>
</tbody>
</table>

<table class="engineTable">
<caption>Innings by innings list</caption>
<thead>
 <tr class="headlinks">
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=3;orderby=innings_number;template=results;type=allround;view=innings" class="black-link" title="sort by innings number in match">Inns</a></th>
  <th class="padAst" nowrap=""><a href="/ci/engine/player/348144.html?class=3;orderby=batted_score;template=results;type=allround;view=innings" title="sort by runs scored" class="black-link">Score</a></th>
  <th title="overs bowled" nowrap="">Overs</th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=3;orderby=conceded;template=results;type=allround;view=innings" title="sort by runs conceded" class="black-link">Conc</a></th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=3;orderby=wickets;template=results;type=allround;view=innings" title="sort by wickets taken" class="black-link">Wkts</a></th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=3;orderby=caught;template=results;type=allround;view=innings" class="black-link" title="sort by catches taken">Ct</a></th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=3;orderby=stumped;template=results;type=allround;view=innings" title="sort by stumpings made" class="black-link">St</a></th>
  <th nowrap=""></th>
  <th title="opposition team name" class="left" nowrap="">Opposition</th>
  <th title="ground played on" class="left" nowrap="">Ground</th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=3;orderby=start;orderbyad=reverse;template=results;type=allround;view=innings" title="sort by start date" class="black-link">Start Date<img src="http://i.imgci.com/espncricinfo/blackArrowUp.gif" width="10" height="10" border="0" alt="Ascending" style="vertical-align: middle;"></a></th>
  <th></th>
 </tr>
</thead>
<tbody>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>7 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913663.html" title="view the scorecard for this row">T20I # 566</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>15*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>7 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913663.html" title="view the scorecard for this row">T20I # 566</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>23 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050217.html" title="view the scorecard for this row">T20I # 568</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>55*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>23 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050217.html" title="view the scorecard for this row">T20I # 568</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">19</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>24 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050219.html" title="view the scorecard for this row">T20I # 569</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>24 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050219.html" title="view the scorecard for this row">T20I # 569</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>27 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050221.html" title="view the scorecard for this row">T20I # 570</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>27*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>27 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050221.html" title="view the scorecard for this row">T20I # 570</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59429.html" class="data-link">Bridgetown</a></td>
  <td nowrap="nowrap"><b>26 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077947.html" title="view the scorecard for this row">T20I # 602</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">29</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59429.html" class="data-link">Bridgetown</a></td>
  <td nowrap="nowrap"><b>26 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077947.html" title="view the scorecard for this row">T20I # 602</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">27</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>30 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077948.html" title="view the scorecard for this row">T20I # 603</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>30 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077948.html" title="view the scorecard for this row">T20I # 603</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">43</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>1 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1085495.html" title="view the scorecard for this row">T20I # 604</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>1 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1085495.html" title="view the scorecard for this row">T20I # 604</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>2 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1085496.html" title="view the scorecard for this row">T20I # 605</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">38</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>2 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1085496.html" title="view the scorecard for this row">T20I # 605</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">86</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/89.html" class="data-link">World-XI</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>12 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1117821.html" title="view the scorecard for this row">T20I # 619</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/89.html" class="data-link">World-XI</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>12 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1117821.html" title="view the scorecard for this row">T20I # 619</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">45</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/89.html" class="data-link">World-XI</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>13 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1117822.html" title="view the scorecard for this row">T20I # 620</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/89.html" class="data-link">World-XI</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>13 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1117822.html" title="view the scorecard for this row">T20I # 620</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">48</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/89.html" class="data-link">World-XI</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>15 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1117824.html" title="view the scorecard for this row">T20I # 621</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/89.html" class="data-link">World-XI</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>15 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1117824.html" title="view the scorecard for this row">T20I # 621</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>26 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120291.html" title="view the scorecard for this row">T20I # 625</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">1</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>26 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120291.html" title="view the scorecard for this row">T20I # 625</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>27 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120292.html" title="view the scorecard for this row">T20I # 627</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">1</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>27 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120292.html" title="view the scorecard for this row">T20I # 627</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>34*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>29 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120293.html" title="view the scorecard for this row">T20I # 629</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>29 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120293.html" title="view the scorecard for this row">T20I # 629</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">41</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58899.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>22 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115807.html" title="view the scorecard for this row">T20I # 639</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58899.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>22 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115807.html" title="view the scorecard for this row">T20I # 639</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>50*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58792.html" class="data-link">Auckland</a></td>
  <td nowrap="nowrap"><b>25 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115808.html" title="view the scorecard for this row">T20I # 640</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58792.html" class="data-link">Auckland</a></td>
  <td nowrap="nowrap"><b>25 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115808.html" title="view the scorecard for this row">T20I # 640</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">18</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/444258.html" class="data-link">Mount Maunganui</a></td>
  <td nowrap="nowrap"><b>28 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115809.html" title="view the scorecard for this row">T20I # 641</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/444258.html" class="data-link">Mount Maunganui</a></td>
  <td nowrap="nowrap"><b>28 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115809.html" title="view the scorecard for this row">T20I # 641</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">17</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>1 Apr 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1140069.html" title="view the scorecard for this row">T20I # 663</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>1 Apr 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1140069.html" title="view the scorecard for this row">T20I # 663</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>97*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>2 Apr 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1140070.html" title="view the scorecard for this row">T20I # 664</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>2 Apr 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1140070.html" title="view the scorecard for this row">T20I # 664</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>3 Apr 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1140071.html" title="view the scorecard for this row">T20I # 665</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">51</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>3 Apr 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1140071.html" title="view the scorecard for this row">T20I # 665</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>68*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>24 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157372.html" title="view the scorecard for this row">T20I # 701</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>24 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157372.html" title="view the scorecard for this row">T20I # 701</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">45</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>26 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157373.html" title="view the scorecard for this row">T20I # 702</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>26 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157373.html" title="view the scorecard for this row">T20I # 702</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">50</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>28 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157374.html" title="view the scorecard for this row">T20I # 704</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>28 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157374.html" title="view the scorecard for this row">T20I # 704</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">7</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>31 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157375.html" title="view the scorecard for this row">T20I # 705</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>31 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157375.html" title="view the scorecard for this row">T20I # 705</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>2 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157376.html" title="view the scorecard for this row">T20I # 706</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">40</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>2 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157376.html" title="view the scorecard for this row">T20I # 706</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">79</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>4 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157377.html" title="view the scorecard for this row">T20I # 708</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>4 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157377.html" title="view the scorecard for this row">T20I # 708</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>1 Feb 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144161.html" title="view the scorecard for this row">T20I # 732</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">38</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>1 Feb 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144161.html" title="view the scorecard for this row">T20I # 732</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>3 Feb 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144162.html" title="view the scorecard for this row">T20I # 734</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">90</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>3 Feb 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144162.html" title="view the scorecard for this row">T20I # 734</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">23</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>6 Feb 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144163.html" title="view the scorecard for this row">T20I # 736</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>6 Feb 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144163.html" title="view the scorecard for this row">T20I # 736</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">65</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>5 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152840.html" title="view the scorecard for this row">T20I # 772</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>5 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152840.html" title="view the scorecard for this row">T20I # 772</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>5 Oct 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198489.html" title="view the scorecard for this row">T20I # 914</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">13</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>5 Oct 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198489.html" title="view the scorecard for this row">T20I # 914</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>7 Oct 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198490.html" title="view the scorecard for this row">T20I # 922</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">3</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>7 Oct 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198490.html" title="view the scorecard for this row">T20I # 922</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>9 Oct 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198491.html" title="view the scorecard for this row">T20I # 925</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">27</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>9 Oct 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198491.html" title="view the scorecard for this row">T20I # 925</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>59*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183527.html" title="view the scorecard for this row">T20I # 999</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183527.html" title="view the scorecard for this row">T20I # 999</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">50</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56370.html" class="data-link">Canberra</a></td>
  <td nowrap="nowrap"><b>5 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183528.html" title="view the scorecard for this row">T20I # 1002</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56370.html" class="data-link">Canberra</a></td>
  <td nowrap="nowrap"><b>5 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183528.html" title="view the scorecard for this row">T20I # 1002</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">6</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>8 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183529.html" title="view the scorecard for this row">T20I # 1009</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>8 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183529.html" title="view the scorecard for this row">T20I # 1009</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>24 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1213058.html" title="view the scorecard for this row">T20I # 1032</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">0</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>24 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1213058.html" title="view the scorecard for this row">T20I # 1032</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>25 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1213059.html" title="view the scorecard for this row">T20I # 1033</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>66*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>25 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1213059.html" title="view the scorecard for this row">T20I # 1033</a></td>
 </tr>
 <tr class="data1">
  <td>0</td>
  <td class="padAst">TDNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>28 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198244.html" title="view the scorecard for this row">T20I # 1087</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>28 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198244.html" title="view the scorecard for this row">T20I # 1087</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">56</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>30 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198245.html" title="view the scorecard for this row">T20I # 1093</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>30 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198245.html" title="view the scorecard for this row">T20I # 1093</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">21</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>1 Sep 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198246.html" title="view the scorecard for this row">T20I # 1094</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>1 Sep 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198246.html" title="view the scorecard for this row">T20I # 1094</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>7 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233464.html" title="view the scorecard for this row">T20I # 1105</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">82</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>7 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233464.html" title="view the scorecard for this row">T20I # 1105</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>8 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233465.html" title="view the scorecard for this row">T20I # 1106</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">51</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>8 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233465.html" title="view the scorecard for this row">T20I # 1106</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>10 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233466.html" title="view the scorecard for this row">T20I # 1107</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>10 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233466.html" title="view the scorecard for this row">T20I # 1107</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">0</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>11 Feb 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243019.html" title="view the scorecard for this row">T20I # 1120</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>11 Feb 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243019.html" title="view the scorecard for this row">T20I # 1120</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">5</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>13 Feb 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243020.html" title="view the scorecard for this row">T20I # 1121</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>13 Feb 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243020.html" title="view the scorecard for this row">T20I # 1121</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>14 Feb 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243021.html" title="view the scorecard for this row">T20I # 1122</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">44</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>14 Feb 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243021.html" title="view the scorecard for this row">T20I # 1122</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>10 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251575.html" title="view the scorecard for this row">T20I # 1145</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">14</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>10 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251575.html" title="view the scorecard for this row">T20I # 1145</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">50</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>12 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251576.html" title="view the scorecard for this row">T20I # 1146</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>12 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251576.html" title="view the scorecard for this row">T20I # 1146</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>14 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251577.html" title="view the scorecard for this row">T20I # 1147</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">122</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>14 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251577.html" title="view the scorecard for this row">T20I # 1147</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>16 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251578.html" title="view the scorecard for this row">T20I # 1148</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">24</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>16 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251578.html" title="view the scorecard for this row">T20I # 1148</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">2</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>21 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257183.html" title="view the scorecard for this row">T20I # 1154</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>21 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257183.html" title="view the scorecard for this row">T20I # 1154</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>23 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257184.html" title="view the scorecard for this row">T20I # 1156</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">41</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>23 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257184.html" title="view the scorecard for this row">T20I # 1156</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">52</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>25 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257185.html" title="view the scorecard for this row">T20I # 1158</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>25 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257185.html" title="view the scorecard for this row">T20I # 1158</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">85</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>16 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239540.html" title="view the scorecard for this row">T20I # 1191</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>16 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239540.html" title="view the scorecard for this row">T20I # 1191</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>18 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239541.html" title="view the scorecard for this row">T20I # 1193</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">22</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>18 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239541.html" title="view the scorecard for this row">T20I # 1193</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">11</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>20 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239542.html" title="view the scorecard for this row">T20I # 1195</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>20 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239542.html" title="view the scorecard for this row">T20I # 1195</a></td>
 </tr>
 <tr class="data1">
  <td>0</td>
  <td class="padAst">TDNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59429.html" class="data-link">Bridgetown</a></td>
  <td nowrap="nowrap"><b>28 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263164.html" title="view the scorecard for this row">T20I # 1205</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59429.html" class="data-link">Bridgetown</a></td>
  <td nowrap="nowrap"><b>28 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263164.html" title="view the scorecard for this row">T20I # 1205</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">51</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208544.html" class="data-link">Providence</a></td>
  <td nowrap="nowrap"><b>31 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263165.html" title="view the scorecard for this row">T20I # 1208</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208544.html" class="data-link">Providence</a></td>
  <td nowrap="nowrap"><b>31 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263165.html" title="view the scorecard for this row">T20I # 1208</a></td>
 </tr>
 <tr class="data1">
  <td>0</td>
  <td class="padAst">TDNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208544.html" class="data-link">Providence</a></td>
  <td nowrap="nowrap"><b>1 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263166.html" title="view the scorecard for this row">T20I # 1209</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208544.html" class="data-link">Providence</a></td>
  <td nowrap="nowrap"><b>1 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263166.html" title="view the scorecard for this row">T20I # 1209</a></td>
 </tr>
 <tr class="data1">
  <td>0</td>
  <td class="padAst">TDNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208544.html" class="data-link">Providence</a></td>
  <td nowrap="nowrap"><b>3 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263167.html" title="view the scorecard for this row">T20I # 1211</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208544.html" class="data-link">Providence</a></td>
  <td nowrap="nowrap"><b>3 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263167.html" title="view the scorecard for this row">T20I # 1211</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>24 Oct 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273727.html" title="view the scorecard for this row">T20I # 1361</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>68*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>24 Oct 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273727.html" title="view the scorecard for this row">T20I # 1361</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>26 Oct 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273730.html" title="view the scorecard for this row">T20I # 1367</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">9</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>26 Oct 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273730.html" title="view the scorecard for this row">T20I # 1367</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>29 Oct 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273735.html" title="view the scorecard for this row">T20I # 1377</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">51</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>29 Oct 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273735.html" title="view the scorecard for this row">T20I # 1377</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">70</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/28.html" class="data-link">Namibia</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>2 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273742.html" title="view the scorecard for this row">T20I # 1386</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/28.html" class="data-link">Namibia</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>2 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273742.html" title="view the scorecard for this row">T20I # 1386</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">66</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/30.html" class="data-link">Scotland</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>7 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273752.html" title="view the scorecard for this row">T20I # 1406</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/30.html" class="data-link">Scotland</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>7 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273752.html" title="view the scorecard for this row">T20I # 1406</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">39</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>11 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273755.html" title="view the scorecard for this row">T20I # 1420</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>11 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1273755.html" title="view the scorecard for this row">T20I # 1420</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>19 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277974.html" title="view the scorecard for this row">T20I # 1439</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">7</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>19 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277974.html" title="view the scorecard for this row">T20I # 1439</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>20 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277975.html" title="view the scorecard for this row">T20I # 1443</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">1</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>20 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277975.html" title="view the scorecard for this row">T20I # 1443</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>22 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277976.html" title="view the scorecard for this row">T20I # 1447</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">19</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>22 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277976.html" title="view the scorecard for this row">T20I # 1447</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">0</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>13 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1287773.html" title="view the scorecard for this row">T20I # 1448</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>13 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1287773.html" title="view the scorecard for this row">T20I # 1448</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">7</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>14 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1287774.html" title="view the scorecard for this row">T20I # 1449</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>14 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1287774.html" title="view the scorecard for this row">T20I # 1449</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>16 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1287775.html" title="view the scorecard for this row">T20I # 1450</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">79</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>16 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1287775.html" title="view the scorecard for this row">T20I # 1450</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">66</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>5 Apr 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288316.html" title="view the scorecard for this row">T20I # 1504</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>5 Apr 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288316.html" title="view the scorecard for this row">T20I # 1504</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">10</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>28 Aug 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327270.html" title="view the scorecard for this row">T20I # 1750</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>28 Aug 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327270.html" title="view the scorecard for this row">T20I # 1750</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">9</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/19.html" class="data-link">Hong Kong</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>2 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327274.html" title="view the scorecard for this row">T20I # 1756</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/19.html" class="data-link">Hong Kong</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>2 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327274.html" title="view the scorecard for this row">T20I # 1756</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>4 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327276.html" title="view the scorecard for this row">T20I # 1758</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">14</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>4 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327276.html" title="view the scorecard for this row">T20I # 1758</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>7 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327278.html" title="view the scorecard for this row">T20I # 1760</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">0</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>7 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327278.html" title="view the scorecard for this row">T20I # 1760</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">30</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>9 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327280.html" title="view the scorecard for this row">T20I # 1764</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>9 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327280.html" title="view the scorecard for this row">T20I # 1764</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>11 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327281.html" title="view the scorecard for this row">T20I # 1769</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">5</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>11 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327281.html" title="view the scorecard for this row">T20I # 1769</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">31</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>20 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327228.html" title="view the scorecard for this row">T20I # 1789</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>20 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327228.html" title="view the scorecard for this row">T20I # 1789</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>22 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327229.html" title="view the scorecard for this row">T20I # 1793</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>110*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>22 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327229.html" title="view the scorecard for this row">T20I # 1793</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>23 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327230.html" title="view the scorecard for this row">T20I # 1795</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">8</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>23 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327230.html" title="view the scorecard for this row">T20I # 1795</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">36</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>25 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327231.html" title="view the scorecard for this row">T20I # 1798</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>25 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327231.html" title="view the scorecard for this row">T20I # 1798</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">9</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>28 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327232.html" title="view the scorecard for this row">T20I # 1801</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>28 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327232.html" title="view the scorecard for this row">T20I # 1801</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>87*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>30 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327233.html" title="view the scorecard for this row">T20I # 1802</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>30 Sep 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327233.html" title="view the scorecard for this row">T20I # 1802</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>2 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327234.html" title="view the scorecard for this row">T20I # 1804</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">4</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>2 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1327234.html" title="view the scorecard for this row">T20I # 1804</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">22</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>7 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1322334.html" title="view the scorecard for this row">T20I # 1807</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>7 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1322334.html" title="view the scorecard for this row">T20I # 1807</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>8 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1322335.html" title="view the scorecard for this row">T20I # 1809</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>79*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>8 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1322335.html" title="view the scorecard for this row">T20I # 1809</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">21</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>11 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1322337.html" title="view the scorecard for this row">T20I # 1815</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>11 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1322337.html" title="view the scorecard for this row">T20I # 1815</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>13 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1322339.html" title="view the scorecard for this row">T20I # 1818</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">55</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>13 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1322339.html" title="view the scorecard for this row">T20I # 1818</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>14 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1322340.html" title="view the scorecard for this row">T20I # 1819</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">15</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>14 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1322340.html" title="view the scorecard for this row">T20I # 1819</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">0</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>23 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298150.html" title="view the scorecard for this row">T20I # 1842</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>23 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298150.html" title="view the scorecard for this row">T20I # 1842</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>27 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298158.html" title="view the scorecard for this row">T20I # 1849</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">4</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>27 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298158.html" title="view the scorecard for this row">T20I # 1849</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>30 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298163.html" title="view the scorecard for this row">T20I # 1852</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">4</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>30 Oct 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298163.html" title="view the scorecard for this row">T20I # 1852</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">6</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298170.html" title="view the scorecard for this row">T20I # 1861</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298170.html" title="view the scorecard for this row">T20I # 1861</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>6 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298175.html" title="view the scorecard for this row">T20I # 1872</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">25</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>6 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298175.html" title="view the scorecard for this row">T20I # 1872</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>9 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298177.html" title="view the scorecard for this row">T20I # 1877</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">53</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>9 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298177.html" title="view the scorecard for this row">T20I # 1877</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">32</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>13 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298179.html" title="view the scorecard for this row">T20I # 1879</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>13 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1298179.html" title="view the scorecard for this row">T20I # 1879</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">9</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>14 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339614.html" title="view the scorecard for this row">T20I # 2045</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>14 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339614.html" title="view the scorecard for this row">T20I # 2045</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>101*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>15 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339615.html" title="view the scorecard for this row">T20I # 2046</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>15 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339615.html" title="view the scorecard for this row">T20I # 2046</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>17 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339616.html" title="view the scorecard for this row">T20I # 2047</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">1</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>17 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339616.html" title="view the scorecard for this row">T20I # 2047</a></td>
 </tr>
 <tr class="data1">
  <td>0</td>
  <td class="padAst">TDNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>20 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339617.html" title="view the scorecard for this row">T20I # 2048</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>20 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339617.html" title="view the scorecard for this row">T20I # 2048</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">19</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>24 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339618.html" title="view the scorecard for this row">T20I # 2049</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>24 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339618.html" title="view the scorecard for this row">T20I # 2049</a></td>
 </tr>
</tbody>
</table>

<div id="engine-dd-menu" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Return to main menus</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/348144.html?class=3;type=allround;view=innings">Return to the query menu</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;type=allround">Return to cleared query menu</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/stats">Statsguru main menu</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-view" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Change allround view</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround">Career summary</a></li>
  <div class="engine-dd-sep"></div>
  <li><b>Innings by innings list</b></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=match">Match by match list</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=cumulative">Cumulative averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=reverse_cumulative">Reverse cumulative</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=series">Series averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=tour">Tour averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=ground">Ground averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=results">Match results</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=awards_match">Match awards</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=awards_series">Series awards</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-remove" class="engine-dd" style="z-index:99999;">
</div>
<div id="engine-dd-class" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Change type of match</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=innings">Test matches</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=innings">One-Day Internationals</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=innings">Twenty20 Internationals</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=11;template=results;type=allround;view=innings">Combined Test, ODI and T20I records</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=21;template=results;type=allround;view=innings">Under-19s Youth One-Day Internationals</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=22;template=results;type=allround;view=innings">Under-19s Youth Twenty20 Internationals</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-type" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Change analysis type</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=batting;view=innings">Batting analysis</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=bowling;view=innings">Bowling analysis</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=3;template=results;type=fielding;view=innings">Fielding analysis</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<table class="engineTable" style="margin:0px;">
 <tbody><tr class="data2">
  <td class="left">
   <b>Statsguru includes the following current or recent Twenty20 Internationals:</b>
  </td>
 </tr>
 <tr class="data2">
  <td class="left">
West Indies v England at Tarouba, 4th T20I, Dec 19, 2023
[<a href="/ci/engine/match/1373582.html">T20I # 2414</a>]<br>
  </td>
 </tr>
 <tr class="data2">
  <td class="left">
Kenya v Uganda at Benoni, final, Dec 19, 2023
[<a href="/ci/engine/match/1412226.html">T20I # 2413</a>]<br>
  </td>
 </tr>
 <tr class="data2">
  <td class="left">
Botswana v Malawi at Benoni, Africa Cricket Association Cup 3rd place play-off, Dec 19, 2023
[<a href="/ci/engine/match/1412225.html">T20I # 2412</a>]<br>
  </td>
 </tr>
</tbody></table>
<style type="text/css">
.popup {
	position:absolute;
}
</style>
<table width="98%" border="0" cellspacing="0" cellpadding="0" align="left">
  <tbody><tr>
    <td colspan="2" height="10"></td>
  </tr>
  <tr>
    <td width="30%">&nbsp;</td>
    <td width="70%"><table width="135" border="0" cellspacing="0" cellpadding="0" align="right">
        <tbody><tr>
          <td width="78" align="center"><a href="/ci/content/submit/forms/feedback.html" target="_blank"><img src="https://i.imgci.com/espncricinfo/ciPhoto_feedback-bttn.jpg" alt="Feedback" width="78" height="20" border="0" align="absmiddle" title="Feedback"></a></td>
          <td width="53" align="center"><a href="/ci/engine/player/348144.html?class=3;template=results;type=allround;view=innings;wrappertype=print" target="_top"><img src="https://i.imgci.com/espncricinfo/ciPhoto_print-bttn.jpg" alt="Print this page" width="53" height="20" border="0" align="absmiddle" title="Print this page"></a></td>
        </tr>
      </tbody></table></td>
  </tr>
  <tr>
    <td colspan="2" height="10"></td>
  </tr>
</tbody></table>
 </div>
    ''';

    final document = htmlParser.parse(htmlContent);
    final tables = document.querySelectorAll('.engineTable');

    if (tables.length >= 1) {
      final dataRows = tables[3].querySelectorAll('tr');

      for (var i = 1; i < dataRows.length; i++) {
        final columns = dataRows[i].querySelectorAll('td');
        if (columns.length >= 1) {
          final rowData = {
            'Inns': columns[0].text.trim(),
            'Runs': columns[1].text.trim(),
            'Overs': columns[2].text.trim(),
            'Opposition': columns[8].text.trim(),
            'Ground': columns[9].text.trim(),
            'Date': columns[10].text.trim(),
          };
          scoreData.add(rowData);
        }
      }
      setState(() {});
    } }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.blueGrey[800],
          title: Row(
            children: [
              GestureDetector(
                  onTap: (){
                    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)
                    =>FirstScreen()), (route) => false);
                  },
                  child: Icon(Icons.arrow_back,)),
              SizedBox(width: 30,),
              Text('Player stats'),
              Padding(
                padding: EdgeInsets.only(top: 4),
                child: DropdownButton(
                  underline: SizedBox(),
                  icon: Icon(Icons.sort,
                    color: Colors.white,),
                  items: [
                    DropdownMenuItem(
                      value: 'highestScore',
                      child: Text('Sort by highest score'),
                    ),
                    DropdownMenuItem(
                      value: 'lowestScore',
                      child: Text('Sort by lowest score'),
                    ),
                    DropdownMenuItem(
                      value: 'date',
                      child: Text('Sort by recent matches'),
                    ),
                    DropdownMenuItem(
                      value: 'default',
                      child: Text('Default'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      if (value == 'highestScore') {
                        scoreData.sort((a, b) {
                          var runA = int.tryParse(a['Runs']!) ?? 0;
                          var runB = int.tryParse(b['Runs']!) ?? 0;
                          return runB.compareTo(runA);
                        });
                      }
                      else if (value == 'lowestScore') {
                        scoreData.sort((a, b) {
                          var runA = int.tryParse(a['Runs']!) ?? 0;
                          var runB = int.tryParse(b['Runs']!) ?? 0;
                          return runA.compareTo(runB);  });
                      }
                      else if (value == 'date') {
                        scoreData.sort((a, b) {
                          var dateFormat = DateFormat("dd MMM yyyy");
                          var dateA = dateFormat.parse(a['Date']!, true);
                          var dateB = dateFormat.parse(b['Date']!, true);

                          if (dateA != null && dateB != null) {
                            return dateB.compareTo(dateA);
                          }
                          else {
                            return 0;
                          }
                        });
                      }
                      else if (value == 'default') {
                        scoreData.sort((a, b) {
                          var dateFormat = DateFormat("dd MMM yyyy");
                          var dateA = dateFormat.parse(a['Date']!, true);
                          var dateB = dateFormat.parse(b['Date']!, true);

                          if (dateA != null && dateB != null) {
                            return dateA.compareTo(dateB);
                          }
                          else {
                            return 0;
                          }
                        });
                      }
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        body: loading? Center(
          child: CircularProgressIndicator(color: Colors.white,),
        ) : Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Row(
                          children: [
                            Text('Babar Azam:',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white
                              ),),
                            SizedBox(width: 110),
                            DropdownButton(
                              underline: SizedBox(),
                              icon: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.blueGrey[700]
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text('Format  🔃',
                                    style: TextStyle(
                                        color: Colors.white
                                    ),),
                                ),
                              ),
                              items: [
                                DropdownMenuItem(
                                  value: 'test',
                                  child: Text('Test'),
                                ),
                                DropdownMenuItem(
                                  value: 't20',
                                  child: Text('T20I'),
                                ),
                                DropdownMenuItem(
                                  value: 'odi',
                                  child: Text('ODI'),
                                ),
                              ],
                              onChanged: (value) {
                               setState(() {
                                 if (value == 'test') {
                                   Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)
                                   => Test()), (route) => false);
                                 }
                                 else if (value == 't20') {
                                   Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)
                                   => T20()), (route) => false);
                                 }
                                 else if (value == 'odi') {
                                   Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)
                                   => ScoreDataWidget()), (route) => false);
                                 }
                               });
                              },
                            ),
                          ] ) )
                ],
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(8,0,8,14),
                child: Text('Innings by innings list T20Is:',
                  style: TextStyle(
                      fontSize: 17,
                      color: Colors.white
                  ),),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: scoreData.length,
                  itemBuilder: (context, index) {
                    final data = scoreData[index];
                    return Container(
                      margin: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                          color: Colors.blueGrey[700],
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.0),
                        child: ListTile(
                          title: Text('Opposition: ${data['Opposition']}',
                            style: TextStyle(
                                color: Colors.white
                            ),),
                          subtitle: Wrap(
                            children: [
                              Text('Inns: ${data['Inns']}',
                                style: TextStyle(
                                    color: Colors.white
                                ),),
                              SizedBox(width: 18,),
                              Text('Runs: ${data['Runs']}',
                                style: TextStyle(
                                    color: Colors.white
                                ),),
                              SizedBox(width: 18,),
                              Text('Overs: ${data['Overs']}',
                                style: TextStyle(
                                    color: Colors.white
                                ),),
                              SizedBox(width: 18,),
                              Text.rich(TextSpan(
                                  children: [
                                    TextSpan(text: '🏟️',
                                        style: TextStyle(
                                            fontSize: 17,
                                            color: Colors.white
                                        )),
                                    TextSpan(text: ': ${data['Ground']}',
                                      style: TextStyle(
                                          color: Colors.white
                                      ),)
                                  ]
                              )),
                              SizedBox(width: 18,),
                              Text('Date: ${data['Date']}',
                                style: TextStyle(
                                    color: Colors.white
                                ),),
                              //    Text('Avg: ${data['Avg']}'),
                              //    Text('100: ${data['100']}'),
                              //    Text('4s: ${data['4s']}'),

                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
