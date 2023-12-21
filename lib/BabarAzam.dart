import 'package:flutter/material.dart';
import 'package:html/parser.dart' as htmlParser;
import 'package:html/dom.dart' as htmlDom;
import 'package:intl/intl.dart';
import 'package:untitled/FirstScreen.dart';
import 'package:untitled/Format/test.dart';
import 'package:untitled/Format/t20.dart';

class ScoreDataWidget extends StatefulWidget {
  @override
  _ScoreDataWidgetState createState() => _ScoreDataWidgetState();
}

class _ScoreDataWidgetState extends State<ScoreDataWidget> {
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
   <a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=innings">Tests (2016/17 - 2023)</a>
  </li>
  <li class="current">
   <a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=innings">ODIs (2015 - 2023/24)</a>
  </li>
  <li class="">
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
[<a href="javascript:void(0)" onmouseover="menuLayers.show('engine-dd-view', event); window.status='change view'; return true" onmouseout="menuLayers.hide()">change view</a>]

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
<a href="/ci/engine/player/348144.html?class=2;type=allround;view=innings"><img src="http://i.imgci.com/espncricinfo/dblBakArwB.gif" width="9" height="7" border="0" style="vertical-align: bottom; margin: 0px 7px 3px 0px;" alt="">Return to query menu</a><br><a href="/ci/engine/player/348144.html?class=2;type=allround"><img src="http://i.imgci.com/espncricinfo/dblBakArwW.gif" width="9" height="7" border="0" style="vertical-align: bottom; margin: 0px 7px 3px 0px;" alt="">Cleared query menu</a><br>  </td>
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
  <td class="left" nowrap="nowrap">2015-2023</td>
  <td>117</td>
  <td>5729</td>
  <td class="padAst">158</td>
  <td>56.72</td>
  <td>19</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td class="padDp2" nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>50</td>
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
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=2;orderby=innings_number;template=results;type=allround;view=innings" title="sort by innings number in match" class="black-link">Inns</a></th>
  <th class="padAst" nowrap=""><a href="/ci/engine/player/348144.html?class=2;orderby=batted_score;template=results;type=allround;view=innings" title="sort by runs scored" class="black-link">Score</a></th>
  <th title="overs bowled" nowrap="">Overs</th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=2;orderby=conceded;template=results;type=allround;view=innings" class="black-link" title="sort by runs conceded">Conc</a></th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=2;orderby=wickets;template=results;type=allround;view=innings" class="black-link" title="sort by wickets taken">Wkts</a></th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=2;orderby=caught;template=results;type=allround;view=innings" title="sort by catches taken" class="black-link">Ct</a></th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=2;orderby=stumped;template=results;type=allround;view=innings" class="black-link" title="sort by stumpings made">St</a></th>
  <th nowrap=""></th>
  <th title="opposition team name" class="left" nowrap="">Opposition</th>
  <th title="ground played on" class="left" nowrap="">Ground</th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=2;orderby=start;orderbyad=reverse;template=results;type=allround;view=innings" class="black-link" title="sort by start date">Start Date<img src="http://i.imgci.com/espncricinfo/blackArrowUp.gif" width="10" height="10" border="0" alt="Ascending" style="vertical-align: middle;"></a></th>
  <th></th>
 </tr>
</thead>
<tbody>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">54</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>31 May 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/868731.html" title="view the scorecard for this row">ODI # 3653</a></td>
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
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>31 May 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/868731.html" title="view the scorecard for this row">ODI # 3653</a></td>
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
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>11 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/860269.html" title="view the scorecard for this row">ODI # 3664</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>11 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/860269.html" title="view the scorecard for this row">ODI # 3664</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">12</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>15 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/860271.html" title="view the scorecard for this row">ODI # 3669</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>15 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/860271.html" title="view the scorecard for this row">ODI # 3669</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>11 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/902641.html" title="view the scorecard for this row">ODI # 3707</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>62*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>11 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/902641.html" title="view the scorecard for this row">ODI # 3707</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>13 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/902643.html" title="view the scorecard for this row">ODI # 3708</a></td>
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
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>13 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/902643.html" title="view the scorecard for this row">ODI # 3708</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>17 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/902645.html" title="view the scorecard for this row">ODI # 3710</a></td>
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
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>17 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/902645.html" title="view the scorecard for this row">ODI # 3710</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>20 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/902647.html" title="view the scorecard for this row">ODI # 3712</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>20 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/902647.html" title="view the scorecard for this row">ODI # 3712</a></td>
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
  <td class="left"><a href="/ci/content/ground/58895.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>25 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/914227.html" title="view the scorecard for this row">ODI # 3728</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">62</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58895.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>25 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/914227.html" title="view the scorecard for this row">ODI # 3728</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">83</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58792.html" class="data-link">Auckland</a></td>
  <td nowrap="nowrap"><b>31 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/914265.html" title="view the scorecard for this row">ODI # 3730</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58792.html" class="data-link">Auckland</a></td>
  <td nowrap="nowrap"><b>31 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/914265.html" title="view the scorecard for this row">ODI # 3730</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">29</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/29.html" class="data-link">Ireland</a></td>
  <td class="left"><a href="/ci/content/ground/58607.html" class="data-link">Dublin (Malahide)</a></td>
  <td nowrap="nowrap"><b>18 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913649.html" title="view the scorecard for this row">ODI # 3767</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/29.html" class="data-link">Ireland</a></td>
  <td class="left"><a href="/ci/content/ground/58607.html" class="data-link">Dublin (Malahide)</a></td>
  <td nowrap="nowrap"><b>18 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913649.html" title="view the scorecard for this row">ODI # 3767</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">40</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>24 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913653.html" title="view the scorecard for this row">ODI # 3770</a></td>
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
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>24 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913653.html" title="view the scorecard for this row">ODI # 3770</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>27 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913655.html" title="view the scorecard for this row">ODI # 3771</a></td>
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
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>27 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913655.html" title="view the scorecard for this row">ODI # 3771</a></td>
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
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>30 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913657.html" title="view the scorecard for this row">ODI # 3773</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>30 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913657.html" title="view the scorecard for this row">ODI # 3773</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">12</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>1 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913659.html" title="view the scorecard for this row">ODI # 3775</a></td>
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
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>1 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913659.html" title="view the scorecard for this row">ODI # 3775</a></td>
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
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>4 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913661.html" title="view the scorecard for this row">ODI # 3777</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">31</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>4 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/913661.html" title="view the scorecard for this row">ODI # 3777</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">120</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>30 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050223.html" title="view the scorecard for this row">ODI # 3784</a></td>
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
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>30 Sep 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050223.html" title="view the scorecard for this row">ODI # 3784</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">123</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>2 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050225.html" title="view the scorecard for this row">ODI # 3788</a></td>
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
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>2 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050225.html" title="view the scorecard for this row">ODI # 3788</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">117</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>5 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050227.html" title="view the scorecard for this row">ODI # 3789</a></td>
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
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>5 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050227.html" title="view the scorecard for this row">ODI # 3789</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>13 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000887.html" title="view the scorecard for this row">ODI # 3817</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">33</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>13 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000887.html" title="view the scorecard for this row">ODI # 3817</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>15 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000889.html" title="view the scorecard for this row">ODI # 3818</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">34</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>15 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000889.html" title="view the scorecard for this row">ODI # 3818</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">84</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>19 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000891.html" title="view the scorecard for this row">ODI # 3820</a></td>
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
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>19 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000891.html" title="view the scorecard for this row">ODI # 3820</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>22 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000893.html" title="view the scorecard for this row">ODI # 3822</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">31</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>22 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000893.html" title="view the scorecard for this row">ODI # 3822</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>26 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000895.html" title="view the scorecard for this row">ODI # 3826</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">100</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>26 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000895.html" title="view the scorecard for this row">ODI # 3826</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">13</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208544.html" class="data-link">Providence</a></td>
  <td nowrap="nowrap"><b>7 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077949.html" title="view the scorecard for this row">ODI # 3861</a></td>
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
  <td class="left"><a href="/ci/content/ground/208544.html" class="data-link">Providence</a></td>
  <td nowrap="nowrap"><b>7 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077949.html" title="view the scorecard for this row">ODI # 3861</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>125*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208544.html" class="data-link">Providence</a></td>
  <td nowrap="nowrap"><b>9 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077950.html" title="view the scorecard for this row">ODI # 3862</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208544.html" class="data-link">Providence</a></td>
  <td nowrap="nowrap"><b>9 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077950.html" title="view the scorecard for this row">ODI # 3862</a></td>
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
  <td nowrap="nowrap"><b>11 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077951.html" title="view the scorecard for this row">ODI # 3863</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">16</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208544.html" class="data-link">Providence</a></td>
  <td nowrap="nowrap"><b>11 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077951.html" title="view the scorecard for this row">ODI # 3863</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>4 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022353.html" title="view the scorecard for this row">ODI # 3878</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>4 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022353.html" title="view the scorecard for this row">ODI # 3878</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>7 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022359.html" title="view the scorecard for this row">ODI # 3881</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>31*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>7 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022359.html" title="view the scorecard for this row">ODI # 3881</a></td>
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
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>12 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022369.html" title="view the scorecard for this row">ODI # 3888</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">10</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>12 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022369.html" title="view the scorecard for this row">ODI # 3888</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>14 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022371.html" title="view the scorecard for this row">ODI # 3889</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>38*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>14 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022371.html" title="view the scorecard for this row">ODI # 3889</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">46</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>18 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022375.html" title="view the scorecard for this row">ODI # 3894</a></td>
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
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>18 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022375.html" title="view the scorecard for this row">ODI # 3894</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">103</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>13 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120286.html" title="view the scorecard for this row">ODI # 3922</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>13 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120286.html" title="view the scorecard for this row">ODI # 3922</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">101</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>16 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120287.html" title="view the scorecard for this row">ODI # 3924</a></td>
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
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>16 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120287.html" title="view the scorecard for this row">ODI # 3924</a></td>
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
  <td nowrap="nowrap"><b>18 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120288.html" title="view the scorecard for this row">ODI # 3926</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">30</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>18 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120288.html" title="view the scorecard for this row">ODI # 3926</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>20 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120289.html" title="view the scorecard for this row">ODI # 3927</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>69*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>20 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120289.html" title="view the scorecard for this row">ODI # 3927</a></td>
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
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>23 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120290.html" title="view the scorecard for this row">ODI # 3930</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59392.html" class="data-link">Sharjah</a></td>
  <td nowrap="nowrap"><b>23 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120290.html" title="view the scorecard for this row">ODI # 3930</a></td>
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
  <td class="left"><a href="/ci/content/ground/58895.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>6 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115802.html" title="view the scorecard for this row">ODI # 3946</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58895.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>6 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115802.html" title="view the scorecard for this row">ODI # 3946</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/424917.html" class="data-link">Nelson</a></td>
  <td nowrap="nowrap"><b>9 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115803.html" title="view the scorecard for this row">ODI # 3947</a></td>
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
  <td class="left"><a href="/ci/content/ground/424917.html" class="data-link">Nelson</a></td>
  <td nowrap="nowrap"><b>9 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115803.html" title="view the scorecard for this row">ODI # 3947</a></td>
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
  <td class="left"><a href="/ci/content/ground/58827.html" class="data-link">Dunedin</a></td>
  <td nowrap="nowrap"><b>13 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115804.html" title="view the scorecard for this row">ODI # 3949</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58827.html" class="data-link">Dunedin</a></td>
  <td nowrap="nowrap"><b>13 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115804.html" title="view the scorecard for this row">ODI # 3949</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">3</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>16 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115805.html" title="view the scorecard for this row">ODI # 3953</a></td>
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
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>16 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115805.html" title="view the scorecard for this row">ODI # 3953</a></td>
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
  <td class="left"><a href="/ci/content/ground/58895.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>19 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115806.html" title="view the scorecard for this row">ODI # 3957</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">10</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58895.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>19 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1115806.html" title="view the scorecard for this row">ODI # 3957</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>13 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1142920.html" title="view the scorecard for this row">ODI # 4015</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>13 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1142920.html" title="view the scorecard for this row">ODI # 4015</a></td>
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
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>16 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1142921.html" title="view the scorecard for this row">ODI # 4017</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>29*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>16 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1142921.html" title="view the scorecard for this row">ODI # 4017</a></td>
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
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>18 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1142922.html" title="view the scorecard for this row">ODI # 4019</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>19*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>18 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1142922.html" title="view the scorecard for this row">ODI # 4019</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>20 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1142923.html" title="view the scorecard for this row">ODI # 4020</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>20 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1142923.html" title="view the scorecard for this row">ODI # 4020</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>106*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>22 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1142924.html" title="view the scorecard for this row">ODI # 4021</a></td>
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
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>22 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1142924.html" title="view the scorecard for this row">ODI # 4021</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/19.html" class="data-link">Hong Kong</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>16 Sep 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153244.html" title="view the scorecard for this row">ODI # 4037</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">33</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/19.html" class="data-link">Hong Kong</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>16 Sep 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153244.html" title="view the scorecard for this row">ODI # 4037</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">47</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>19 Sep 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153247.html" title="view the scorecard for this row">ODI # 4040</a></td>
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
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>19 Sep 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153247.html" title="view the scorecard for this row">ODI # 4040</a></td>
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
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>21 Sep 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153250.html" title="view the scorecard for this row">ODI # 4043</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">66</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>21 Sep 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153250.html" title="view the scorecard for this row">ODI # 4043</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>23 Sep 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153251.html" title="view the scorecard for this row">ODI # 4044</a></td>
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
  <td nowrap="nowrap"><b>23 Sep 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153251.html" title="view the scorecard for this row">ODI # 4044</a></td>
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
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>26 Sep 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153254.html" title="view the scorecard for this row">ODI # 4047</a></td>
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
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>26 Sep 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153254.html" title="view the scorecard for this row">ODI # 4047</a></td>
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
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>7 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157378.html" title="view the scorecard for this row">ODI # 4066</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>7 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157378.html" title="view the scorecard for this row">ODI # 4066</a></td>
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
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>9 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157379.html" title="view the scorecard for this row">ODI # 4068</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">46</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>9 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157379.html" title="view the scorecard for this row">ODI # 4068</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">92</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>11 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157380.html" title="view the scorecard for this row">ODI # 4070</a></td>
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
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>11 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157380.html" title="view the scorecard for this row">ODI # 4070</a></td>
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
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>19 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144156.html" title="view the scorecard for this row">ODI # 4080</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">49</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>19 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144156.html" title="view the scorecard for this row">ODI # 4080</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">12</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59089.html" class="data-link">Durban</a></td>
  <td nowrap="nowrap"><b>22 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144157.html" title="view the scorecard for this row">ODI # 4081</a></td>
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
  <td class="left"><a href="/ci/content/ground/59089.html" class="data-link">Durban</a></td>
  <td nowrap="nowrap"><b>22 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144157.html" title="view the scorecard for this row">ODI # 4081</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">69</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>25 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144158.html" title="view the scorecard for this row">ODI # 4084</a></td>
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
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>25 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144158.html" title="view the scorecard for this row">ODI # 4084</a></td>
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
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>27 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144159.html" title="view the scorecard for this row">ODI # 4087</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>41*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>27 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144159.html" title="view the scorecard for this row">ODI # 4087</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">24</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>30 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144160.html" title="view the scorecard for this row">ODI # 4090</a></td>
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
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>30 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144160.html" title="view the scorecard for this row">ODI # 4090</a></td>
 </tr>
 <tr class="data1">
  <td>0</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>TDNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>8 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152841.html" title="view the scorecard for this row">ODI # 4130</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">16</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>8 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152841.html" title="view the scorecard for this row">ODI # 4130</a></td>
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
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>11 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152842.html" title="view the scorecard for this row">ODI # 4133</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>11 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152842.html" title="view the scorecard for this row">ODI # 4133</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">15</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56831.html" class="data-link">Bristol</a></td>
  <td nowrap="nowrap"><b>14 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152843.html" title="view the scorecard for this row">ODI # 4135</a></td>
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
  <td class="left"><a href="/ci/content/ground/56831.html" class="data-link">Bristol</a></td>
  <td nowrap="nowrap"><b>14 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152843.html" title="view the scorecard for this row">ODI # 4135</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">115</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>17 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152844.html" title="view the scorecard for this row">ODI # 4138</a></td>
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
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>17 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152844.html" title="view the scorecard for this row">ODI # 4138</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>19 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152845.html" title="view the scorecard for this row">ODI # 4140</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">80</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>19 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152845.html" title="view the scorecard for this row">ODI # 4140</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>31 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144484.html" title="view the scorecard for this row">ODI # 4144</a></td>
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
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>31 May 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144484.html" title="view the scorecard for this row">ODI # 4144</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">63</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>3 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144488.html" title="view the scorecard for this row">ODI # 4148</a></td>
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
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>3 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144488.html" title="view the scorecard for this row">ODI # 4148</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57351.html" class="data-link">Taunton</a></td>
  <td nowrap="nowrap"><b>12 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144499.html" title="view the scorecard for this row">ODI # 4157</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">30</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57351.html" class="data-link">Taunton</a></td>
  <td nowrap="nowrap"><b>12 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144499.html" title="view the scorecard for this row">ODI # 4157</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>16 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144504.html" title="view the scorecard for this row">ODI # 4161</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">48</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>16 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144504.html" title="view the scorecard for this row">ODI # 4161</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">69</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>23 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144512.html" title="view the scorecard for this row">ODI # 4171</a></td>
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
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>23 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144512.html" title="view the scorecard for this row">ODI # 4171</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>26 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144515.html" title="view the scorecard for this row">ODI # 4174</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>101*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>26 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144515.html" title="view the scorecard for this row">ODI # 4174</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>29 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144518.html" title="view the scorecard for this row">ODI # 4177</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">45</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>29 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144518.html" title="view the scorecard for this row">ODI # 4177</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">96</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>5 Jul 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144525.html" title="view the scorecard for this row">ODI # 4186</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>5 Jul 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144525.html" title="view the scorecard for this row">ODI # 4186</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">115</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>30 Sep 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198487.html" title="view the scorecard for this row">ODI # 4211</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>30 Sep 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198487.html" title="view the scorecard for this row">ODI # 4211</a></td>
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
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>2 Oct 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198488.html" title="view the scorecard for this row">ODI # 4212</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">31</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>2 Oct 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198488.html" title="view the scorecard for this row">ODI # 4212</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>30 Oct 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233461.html" title="view the scorecard for this row">ODI # 4262</a></td>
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
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>30 Oct 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233461.html" title="view the scorecard for this row">ODI # 4262</a></td>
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
  <td nowrap="nowrap"><b>1 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233462.html" title="view the scorecard for this row">ODI # 4263</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>77*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>1 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233462.html" title="view the scorecard for this row">ODI # 4263</a></td>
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
  <td nowrap="nowrap"><b>3 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233463.html" title="view the scorecard for this row">ODI # 4264</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">125</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>3 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1233463.html" title="view the scorecard for this row">ODI # 4264</a></td>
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
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>2 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251572.html" title="view the scorecard for this row">ODI # 4285</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">103</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>2 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251572.html" title="view the scorecard for this row">ODI # 4285</a></td>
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
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>4 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251573.html" title="view the scorecard for this row">ODI # 4286</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">31</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>4 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251573.html" title="view the scorecard for this row">ODI # 4286</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">94</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>7 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251574.html" title="view the scorecard for this row">ODI # 4287</a></td>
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
  <td nowrap="nowrap"><b>7 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1251574.html" title="view the scorecard for this row">ODI # 4287</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>8 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239537.html" title="view the scorecard for this row">ODI # 4299</a></td>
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
  <td nowrap="nowrap"><b>8 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239537.html" title="view the scorecard for this row">ODI # 4299</a></td>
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
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>10 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239538.html" title="view the scorecard for this row">ODI # 4300</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>10 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239538.html" title="view the scorecard for this row">ODI # 4300</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">158</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>13 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239539.html" title="view the scorecard for this row">ODI # 4303</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>13 Jul 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1239539.html" title="view the scorecard for this row">ODI # 4303</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>29 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288313.html" title="view the scorecard for this row">ODI # 4379</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">57</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>29 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288313.html" title="view the scorecard for this row">ODI # 4379</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>31 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288314.html" title="view the scorecard for this row">ODI # 4380</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">114</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>31 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288314.html" title="view the scorecard for this row">ODI # 4380</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>2 Apr 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288315.html" title="view the scorecard for this row">ODI # 4382</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>105*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>2 Apr 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288315.html" title="view the scorecard for this row">ODI # 4382</a></td>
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
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>8 Jun 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1315038.html" title="view the scorecard for this row">ODI # 4401</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">103</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>8 Jun 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1315038.html" title="view the scorecard for this row">ODI # 4401</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">77</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>10 Jun 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1315039.html" title="view the scorecard for this row">ODI # 4405</a></td>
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
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>10 Jun 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1315039.html" title="view the scorecard for this row">ODI # 4405</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">1</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>12 Jun 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1315040.html" title="view the scorecard for this row">ODI # 4407</a></td>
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
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>12 Jun 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1315040.html" title="view the scorecard for this row">ODI # 4407</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">74</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/58718.html" class="data-link">Rotterdam</a></td>
  <td nowrap="nowrap"><b>16 Aug 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1311737.html" title="view the scorecard for this row">ODI # 4448</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/58718.html" class="data-link">Rotterdam</a></td>
  <td nowrap="nowrap"><b>16 Aug 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1311737.html" title="view the scorecard for this row">ODI # 4448</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/58718.html" class="data-link">Rotterdam</a></td>
  <td nowrap="nowrap"><b>18 Aug 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1311738.html" title="view the scorecard for this row">ODI # 4452</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">57</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/58718.html" class="data-link">Rotterdam</a></td>
  <td nowrap="nowrap"><b>18 Aug 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1311738.html" title="view the scorecard for this row">ODI # 4452</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">91</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/58718.html" class="data-link">Rotterdam</a></td>
  <td nowrap="nowrap"><b>21 Aug 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1311739.html" title="view the scorecard for this row">ODI # 4455</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/58718.html" class="data-link">Rotterdam</a></td>
  <td nowrap="nowrap"><b>21 Aug 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1311739.html" title="view the scorecard for this row">ODI # 4455</a></td>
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
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>9 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339611.html" title="view the scorecard for this row">ODI # 4500</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">66</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>9 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339611.html" title="view the scorecard for this row">ODI # 4500</a></td>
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
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>11 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339612.html" title="view the scorecard for this row">ODI # 4502</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>11 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339612.html" title="view the scorecard for this row">ODI # 4502</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">4</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>13 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339613.html" title="view the scorecard for this row">ODI # 4504</a></td>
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
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>13 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339613.html" title="view the scorecard for this row">ODI # 4504</a></td>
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
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>27 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339619.html" title="view the scorecard for this row">ODI # 4569</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">49</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>27 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339619.html" title="view the scorecard for this row">ODI # 4569</a></td>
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
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>29 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339620.html" title="view the scorecard for this row">ODI # 4571</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">65</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>29 Apr 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339620.html" title="view the scorecard for this row">ODI # 4571</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">54</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>3 May 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339621.html" title="view the scorecard for this row">ODI # 4573</a></td>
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
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>3 May 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339621.html" title="view the scorecard for this row">ODI # 4573</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">107</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>5 May 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339622.html" title="view the scorecard for this row">ODI # 4574</a></td>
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
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>5 May 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339622.html" title="view the scorecard for this row">ODI # 4574</a></td>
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
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>7 May 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339623.html" title="view the scorecard for this row">ODI # 4575</a></td>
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
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>7 May 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339623.html" title="view the scorecard for this row">ODI # 4575</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/434210.html" class="data-link">Hambantota</a></td>
  <td nowrap="nowrap"><b>22 Aug 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1390344.html" title="view the scorecard for this row">ODI # 4625</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/434210.html" class="data-link">Hambantota</a></td>
  <td nowrap="nowrap"><b>22 Aug 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1390344.html" title="view the scorecard for this row">ODI # 4625</a></td>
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
  <td class="left"><a href="/ci/content/ground/434210.html" class="data-link">Hambantota</a></td>
  <td nowrap="nowrap"><b>24 Aug 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1390345.html" title="view the scorecard for this row">ODI # 4626</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/434210.html" class="data-link">Hambantota</a></td>
  <td nowrap="nowrap"><b>24 Aug 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1390345.html" title="view the scorecard for this row">ODI # 4626</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">60</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>26 Aug 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1390346.html" title="view the scorecard for this row">ODI # 4627</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>26 Aug 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1390346.html" title="view the scorecard for this row">ODI # 4627</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">151</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/33.html" class="data-link">Nepal</a></td>
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>30 Aug 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388392.html" title="view the scorecard for this row">ODI # 4628</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/33.html" class="data-link">Nepal</a></td>
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>30 Aug 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388392.html" title="view the scorecard for this row">ODI # 4628</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>2 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388394.html" title="view the scorecard for this row">ODI # 4630</a></td>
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
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>2 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388394.html" title="view the scorecard for this row">ODI # 4630</a></td>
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
  <td nowrap="nowrap"><b>6 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388401.html" title="view the scorecard for this row">ODI # 4634</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">17</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>6 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388401.html" title="view the scorecard for this row">ODI # 4634</a></td>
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
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>10 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388406.html" title="view the scorecard for this row">ODI # 4639</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">10</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>10 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388406.html" title="view the scorecard for this row">ODI # 4639</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">29</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>14 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388410.html" title="view the scorecard for this row">ODI # 4644</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>14 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388410.html" title="view the scorecard for this row">ODI # 4644</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/58142.html" class="data-link">Hyderabad</a></td>
  <td nowrap="nowrap"><b>6 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384393.html" title="view the scorecard for this row">ODI # 4659</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/58142.html" class="data-link">Hyderabad</a></td>
  <td nowrap="nowrap"><b>6 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384393.html" title="view the scorecard for this row">ODI # 4659</a></td>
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
  <td class="left"><a href="/ci/content/ground/58142.html" class="data-link">Hyderabad</a></td>
  <td nowrap="nowrap"><b>10 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384399.html" title="view the scorecard for this row">ODI # 4665</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">10</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58142.html" class="data-link">Hyderabad</a></td>
  <td nowrap="nowrap"><b>10 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384399.html" title="view the scorecard for this row">ODI # 4665</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>14 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384403.html" title="view the scorecard for this row">ODI # 4669</a></td>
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
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>14 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384403.html" title="view the scorecard for this row">ODI # 4669</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>20 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384409.html" title="view the scorecard for this row">ODI # 4675</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">18</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>20 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384409.html" title="view the scorecard for this row">ODI # 4675</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">74</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>23 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384413.html" title="view the scorecard for this row">ODI # 4679</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>23 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384413.html" title="view the scorecard for this row">ODI # 4679</a></td>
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
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>27 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384417.html" title="view the scorecard for this row">ODI # 4683</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>27 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384417.html" title="view the scorecard for this row">ODI # 4683</a></td>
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
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>31 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384422.html" title="view the scorecard for this row">ODI # 4688</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>31 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384422.html" title="view the scorecard for this row">ODI # 4688</a></td>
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
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>4 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384426.html" title="view the scorecard for this row">ODI # 4692</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>4 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384426.html" title="view the scorecard for this row">ODI # 4692</a></td>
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
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>11 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384435.html" title="view the scorecard for this row">ODI # 4701</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>11 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384435.html" title="view the scorecard for this row">ODI # 4701</a></td>
 </tr>
</tbody>
</table>

<div id="engine-dd-view" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Change allround view</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround">Career summary</a></li>
  <div class="engine-dd-sep"></div>
  <li><b>Innings by innings list</b></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=match">Match by match list</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=cumulative">Cumulative averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=reverse_cumulative">Reverse cumulative</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=series">Series averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=tour">Tour averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=ground">Ground averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=results">Match results</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=awards_match">Match awards</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=awards_series">Series awards</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-type" class="engine-dd" style="z-index: 99999; left: 186.5px; top: 51px; visibility: hidden;">
 <ul>
  <li><b>Change analysis type</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=batting;view=innings">Batting analysis</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=bowling;view=innings">Bowling analysis</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;template=results;type=fielding;view=innings">Fielding analysis</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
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
<div id="engine-dd-menu" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Return to main menus</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/348144.html?class=2;type=allround;view=innings">Return to the query menu</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=2;type=allround">Return to cleared query menu</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/stats">Statsguru main menu</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-remove" class="engine-dd" style="z-index:99999;">
</div>
<table class="engineTable" style="margin:0px;">
 <tbody><tr class="data2">
  <td class="left">
   <b>Statsguru includes the following current or recent One-Day Internationals:</b>
  </td>
 </tr>
 <tr class="data2">
  <td class="left">
West Indies v England at Bridgetown, 3rd ODI, Dec 9, 2023
[<a href="/ci/engine/match/1373578.html">ODI # 4708</a>]<br>
  </td>
 </tr>
 <tr class="data2">
  <td class="left">
West Indies v England at North Sound, 2nd ODI, Dec 6, 2023
[<a href="/ci/engine/match/1373577.html">ODI # 4707</a>]<br>
  </td>
 </tr>
 <tr class="data2">
  <td class="left">
West Indies v England at North Sound, 1st ODI, Dec 3, 2023
[<a href="/ci/engine/match/1373576.html">ODI # 4706</a>]<br>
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
          <td width="53" align="center"><a href="/ci/engine/player/348144.html?class=2;template=results;type=allround;view=innings;wrappertype=print" target="_top"><img src="https://i.imgci.com/espncricinfo/ciPhoto_print-bttn.jpg" alt="Print this page" width="53" height="20" border="0" align="absmiddle" title="Print this page"></a></td>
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
          automaticallyImplyLeading: false,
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

                         }
                        });
                      },
                    ),
                 ] ) )
                ],
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(8,0,8,14),
                child: Text('Innings by innings list ODIs:',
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














