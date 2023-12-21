import 'package:flutter/material.dart';
import 'package:html/parser.dart' as htmlParser;
import 'package:html/dom.dart' as htmlDom;
import 'package:intl/intl.dart';
import 'package:untitled/BabarAzam.dart';
import 'package:untitled/FirstScreen.dart';
import 'package:untitled/Format/t20.dart';

class Test extends StatefulWidget {
  const Test({super.key});

  @override
  State<Test> createState() => _TestState();
}

class _TestState extends State<Test> {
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

  <li class="current">
   <a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=innings">Tests (2016/17 - 2023/24)</a>
  </li>
  <li class="">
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
[<a href="javascript:void(0)" onmouseout="menuLayers.hide()" onmouseover="menuLayers.show('engine-dd-type', event); window.status='change type'; return true">change type</a>]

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
<a href="/ci/engine/player/348144.html?class=1;type=allround;view=innings"><img src="http://i.imgci.com/espncricinfo/dblBakArwB.gif" width="9" height="7" border="0" style="vertical-align: bottom; margin: 0px 7px 3px 0px;" alt="">Return to query menu</a><br><a href="/ci/engine/player/348144.html?class=1;type=allround"><img src="http://i.imgci.com/espncricinfo/dblBakArwW.gif" width="9" height="7" border="0" style="vertical-align: bottom; margin: 0px 7px 3px 0px;" alt="">Cleared query menu</a><br>  </td>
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
  <td>50</td>
  <td>3807</td>
  <td class="padAst">196</td>
  <td>47.00</td>
  <td>9</td>
  <td>2</td>
  <td>1/1</td>
  <td>21.00</td>
  <td>0</td>
  <td>37</td>
  <td>0</td>
  <td>26.00</td>
  <td style="white-space: nowrap;"><a href="/ci/content/player/348144.html" title="view the player profile">Profile</a></td>
 </tr>
</tbody>
</table>

<table class="engineTable">
<caption>Innings by innings list</caption>
<thead>
 <tr class="headlinks">
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=1;orderby=innings_number;template=results;type=allround;view=innings" title="sort by innings number in match" class="black-link">Inns</a></th>
  <th class="padAst" nowrap=""><a href="/ci/engine/player/348144.html?class=1;orderby=batted_score;template=results;type=allround;view=innings" title="sort by runs scored" class="black-link">Score</a></th>
  <th title="overs bowled" nowrap="">Overs</th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=1;orderby=conceded;template=results;type=allround;view=innings" class="black-link" title="sort by runs conceded">Conc</a></th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=1;orderby=wickets;template=results;type=allround;view=innings" class="black-link" title="sort by wickets taken">Wkts</a></th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=1;orderby=caught;template=results;type=allround;view=innings" title="sort by catches taken" class="black-link">Ct</a></th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=1;orderby=stumped;template=results;type=allround;view=innings" class="black-link" title="sort by stumpings made">St</a></th>
  <th nowrap=""></th>
  <th title="opposition team name" class="left" nowrap="">Opposition</th>
  <th title="ground played on" class="left" nowrap="">Ground</th>
  <th nowrap=""><a href="/ci/engine/player/348144.html?class=1;orderby=start;orderbyad=reverse;template=results;type=allround;view=innings" class="black-link" title="sort by start date">Start Date<img src="http://i.imgci.com/espncricinfo/blackArrowUp.gif" width="10" height="10" border="0" alt="Ascending" style="vertical-align: middle;"></a></th>
  <th></th>
 </tr>
</thead>
<tbody>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">69</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>13 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050229.html" title="view the scorecard for this row">Test # 2224</a></td>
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
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>13 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050229.html" title="view the scorecard for this row">Test # 2224</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">21</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>13 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050229.html" title="view the scorecard for this row">Test # 2224</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>13 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1050229.html" title="view the scorecard for this row">Test # 2224</a></td>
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
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>17 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1019993.html" title="view the scorecard for this row">Test # 2234</a></td>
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
  <td nowrap="nowrap"><b>17 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1019993.html" title="view the scorecard for this row">Test # 2234</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">29</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>17 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1019993.html" title="view the scorecard for this row">Test # 2234</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>17 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1019993.html" title="view the scorecard for this row">Test # 2234</a></td>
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
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>25 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1019995.html" title="view the scorecard for this row">Test # 2237</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>90*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>25 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1019995.html" title="view the scorecard for this row">Test # 2237</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>25 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1019995.html" title="view the scorecard for this row">Test # 2237</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">16</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>25 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1019995.html" title="view the scorecard for this row">Test # 2237</a></td>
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
  <td nowrap="nowrap"><b>15 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000881.html" title="view the scorecard for this row">Test # 2240</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000881.html" title="view the scorecard for this row">Test # 2240</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000881.html" title="view the scorecard for this row">Test # 2240</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">14</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000881.html" title="view the scorecard for this row">Test # 2240</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000883.html" title="view the scorecard for this row">Test # 2242</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000883.html" title="view the scorecard for this row">Test # 2242</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">3</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000883.html" title="view the scorecard for this row">Test # 2242</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000885.html" title="view the scorecard for this row">Test # 2245</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000885.html" title="view the scorecard for this row">Test # 2245</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000885.html" title="view the scorecard for this row">Test # 2245</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">9</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000885.html" title="view the scorecard for this row">Test # 2245</a></td>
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
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>21 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077953.html" title="view the scorecard for this row">Test # 2259</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">72</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>21 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077953.html" title="view the scorecard for this row">Test # 2259</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>21 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077953.html" title="view the scorecard for this row">Test # 2259</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td>9*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>21 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077953.html" title="view the scorecard for this row">Test # 2259</a></td>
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
  <td nowrap="nowrap"><b>30 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077954.html" title="view the scorecard for this row">Test # 2260</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59429.html" class="data-link">Bridgetown</a></td>
  <td nowrap="nowrap"><b>30 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077954.html" title="view the scorecard for this row">Test # 2260</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59429.html" class="data-link">Bridgetown</a></td>
  <td nowrap="nowrap"><b>30 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077954.html" title="view the scorecard for this row">Test # 2260</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">0</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59429.html" class="data-link">Bridgetown</a></td>
  <td nowrap="nowrap"><b>30 Apr 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077954.html" title="view the scorecard for this row">Test # 2260</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">55</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59480.html" class="data-link">Roseau</a></td>
  <td nowrap="nowrap"><b>10 May 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077955.html" title="view the scorecard for this row">Test # 2261</a></td>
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
  <td class="left"><a href="/ci/content/ground/59480.html" class="data-link">Roseau</a></td>
  <td nowrap="nowrap"><b>10 May 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077955.html" title="view the scorecard for this row">Test # 2261</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">0</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59480.html" class="data-link">Roseau</a></td>
  <td nowrap="nowrap"><b>10 May 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077955.html" title="view the scorecard for this row">Test # 2261</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59480.html" class="data-link">Roseau</a></td>
  <td nowrap="nowrap"><b>10 May 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1077955.html" title="view the scorecard for this row">Test # 2261</a></td>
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
  <td nowrap="nowrap"><b>28 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120284.html" title="view the scorecard for this row">Test # 2275</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">28</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>28 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120284.html" title="view the scorecard for this row">Test # 2275</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>28 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120284.html" title="view the scorecard for this row">Test # 2275</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">3</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>28 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120284.html" title="view the scorecard for this row">Test # 2275</a></td>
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
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>6 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120285.html" title="view the scorecard for this row">Test # 2278</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>6 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120285.html" title="view the scorecard for this row">Test # 2278</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>6 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120285.html" title="view the scorecard for this row">Test # 2278</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">0</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>6 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120285.html" title="view the scorecard for this row">Test # 2278</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">14</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/29.html" class="data-link">Ireland</a></td>
  <td class="left"><a href="/ci/content/ground/58607.html" class="data-link">Dublin (Malahide)</a></td>
  <td nowrap="nowrap"><b>11 May 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1127284.html" title="view the scorecard for this row">Test # 2303</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/29.html" class="data-link">Ireland</a></td>
  <td class="left"><a href="/ci/content/ground/58607.html" class="data-link">Dublin (Malahide)</a></td>
  <td nowrap="nowrap"><b>11 May 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1127284.html" title="view the scorecard for this row">Test # 2303</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/29.html" class="data-link">Ireland</a></td>
  <td class="left"><a href="/ci/content/ground/58607.html" class="data-link">Dublin (Malahide)</a></td>
  <td nowrap="nowrap"><b>11 May 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1127284.html" title="view the scorecard for this row">Test # 2303</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">59</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/29.html" class="data-link">Ireland</a></td>
  <td class="left"><a href="/ci/content/ground/58607.html" class="data-link">Dublin (Malahide)</a></td>
  <td nowrap="nowrap"><b>11 May 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1127284.html" title="view the scorecard for this row">Test # 2303</a></td>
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
  <td nowrap="nowrap"><b>24 May 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119535.html" title="view the scorecard for this row">Test # 2304</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>24 May 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119535.html" title="view the scorecard for this row">Test # 2304</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>24 May 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119535.html" title="view the scorecard for this row">Test # 2304</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>24 May 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119535.html" title="view the scorecard for this row">Test # 2304</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>7 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157370.html" title="view the scorecard for this row">Test # 2320</a></td>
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
  <td nowrap="nowrap"><b>7 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157370.html" title="view the scorecard for this row">Test # 2320</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>28*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>7 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157370.html" title="view the scorecard for this row">Test # 2320</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>7 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157370.html" title="view the scorecard for this row">Test # 2320</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>16 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157371.html" title="view the scorecard for this row">Test # 2322</a></td>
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
  <td nowrap="nowrap"><b>16 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157371.html" title="view the scorecard for this row">Test # 2322</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">99</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>16 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157371.html" title="view the scorecard for this row">Test # 2322</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>16 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157371.html" title="view the scorecard for this row">Test # 2322</a></td>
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
  <td nowrap="nowrap"><b>16 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157381.html" title="view the scorecard for this row">Test # 2327</a></td>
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
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>16 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157381.html" title="view the scorecard for this row">Test # 2327</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>16 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157381.html" title="view the scorecard for this row">Test # 2327</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">13</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>16 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157381.html" title="view the scorecard for this row">Test # 2327</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>127*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>24 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157382.html" title="view the scorecard for this row">Test # 2330</a></td>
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
  <td nowrap="nowrap"><b>24 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157382.html" title="view the scorecard for this row">Test # 2330</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>24 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157382.html" title="view the scorecard for this row">Test # 2330</a></td>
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
  <td nowrap="nowrap"><b>3 Dec 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157383.html" title="view the scorecard for this row">Test # 2332</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>3 Dec 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157383.html" title="view the scorecard for this row">Test # 2332</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>3 Dec 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157383.html" title="view the scorecard for this row">Test # 2332</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">51</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>3 Dec 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157383.html" title="view the scorecard for this row">Test # 2332</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">71</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>26 Dec 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144153.html" title="view the scorecard for this row">Test # 2338</a></td>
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
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>26 Dec 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144153.html" title="view the scorecard for this row">Test # 2338</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">6</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>26 Dec 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144153.html" title="view the scorecard for this row">Test # 2338</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>26 Dec 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144153.html" title="view the scorecard for this row">Test # 2338</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>3 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144154.html" title="view the scorecard for this row">Test # 2340</a></td>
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
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>3 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144154.html" title="view the scorecard for this row">Test # 2340</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">72</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>3 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144154.html" title="view the scorecard for this row">Test # 2340</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>3 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144154.html" title="view the scorecard for this row">Test # 2340</a></td>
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
  <td nowrap="nowrap"><b>11 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144155.html" title="view the scorecard for this row">Test # 2341</a></td>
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
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>11 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144155.html" title="view the scorecard for this row">Test # 2341</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>11 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144155.html" title="view the scorecard for this row">Test # 2341</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">21</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>11 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144155.html" title="view the scorecard for this row">Test # 2341</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183530.html" title="view the scorecard for this row">Test # 2368</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183530.html" title="view the scorecard for this row">Test # 2368</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">104</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183530.html" title="view the scorecard for this row">Test # 2368</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>29 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183531.html" title="view the scorecard for this row">Test # 2372</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">97</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>29 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183531.html" title="view the scorecard for this row">Test # 2372</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">8</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>29 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183531.html" title="view the scorecard for this row">Test # 2372</a></td>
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
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>11 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1206635.html" title="view the scorecard for this row">Test # 2373</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>102*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>11 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1206635.html" title="view the scorecard for this row">Test # 2373</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>19 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1206636.html" title="view the scorecard for this row">Test # 2375</a></td>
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
  <td nowrap="nowrap"><b>19 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1206636.html" title="view the scorecard for this row">Test # 2375</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>100*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>19 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1206636.html" title="view the scorecard for this row">Test # 2375</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>19 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1206636.html" title="view the scorecard for this row">Test # 2375</a></td>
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
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>7 Feb 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1213062.html" title="view the scorecard for this row">Test # 2384</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">143</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>7 Feb 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1213062.html" title="view the scorecard for this row">Test # 2384</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>7 Feb 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1213062.html" title="view the scorecard for this row">Test # 2384</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>5 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198241.html" title="view the scorecard for this row">Test # 2391</a></td>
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
  <td nowrap="nowrap"><b>5 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198241.html" title="view the scorecard for this row">Test # 2391</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">5</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>5 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198241.html" title="view the scorecard for this row">Test # 2391</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>5 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198241.html" title="view the scorecard for this row">Test # 2391</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>13 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198242.html" title="view the scorecard for this row">Test # 2392</a></td>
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
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>13 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198242.html" title="view the scorecard for this row">Test # 2392</a></td>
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
  <td nowrap="nowrap"><b>21 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198243.html" title="view the scorecard for this row">Test # 2393</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">11</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>21 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198243.html" title="view the scorecard for this row">Test # 2393</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>63*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>21 Aug 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1198243.html" title="view the scorecard for this row">Test # 2393</a></td>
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
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>26 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243017.html" title="view the scorecard for this row">Test # 2406</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>26 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243017.html" title="view the scorecard for this row">Test # 2406</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>26 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243017.html" title="view the scorecard for this row">Test # 2406</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">30</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>26 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243017.html" title="view the scorecard for this row">Test # 2406</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>4 Feb 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243018.html" title="view the scorecard for this row">Test # 2408</a></td>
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
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>4 Feb 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243018.html" title="view the scorecard for this row">Test # 2408</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">8</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>4 Feb 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243018.html" title="view the scorecard for this row">Test # 2408</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>4 Feb 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243018.html" title="view the scorecard for this row">Test # 2408</a></td>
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
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>29 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257186.html" title="view the scorecard for this row">Test # 2420</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>29 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257186.html" title="view the scorecard for this row">Test # 2420</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>29 Apr 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257186.html" title="view the scorecard for this row">Test # 2420</a></td>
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
  <td nowrap="nowrap"><b>7 May 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257187.html" title="view the scorecard for this row">Test # 2421</a></td>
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
  <td nowrap="nowrap"><b>7 May 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257187.html" title="view the scorecard for this row">Test # 2421</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>7 May 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1257187.html" title="view the scorecard for this row">Test # 2421</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>12 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263169.html" title="view the scorecard for this row">Test # 2430</a></td>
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
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>12 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263169.html" title="view the scorecard for this row">Test # 2430</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">55</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>12 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263169.html" title="view the scorecard for this row">Test # 2430</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>12 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263169.html" title="view the scorecard for this row">Test # 2430</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">75</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>20 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263170.html" title="view the scorecard for this row">Test # 2431</a></td>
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
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>20 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263170.html" title="view the scorecard for this row">Test # 2431</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">33</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>20 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263170.html" title="view the scorecard for this row">Test # 2431</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>20 Aug 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263170.html" title="view the scorecard for this row">Test # 2431</a></td>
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
  <td class="left"><a href="/ci/content/ground/56658.html" class="data-link">Chattogram</a></td>
  <td nowrap="nowrap"><b>26 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277977.html" title="view the scorecard for this row">Test # 2436</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56658.html" class="data-link">Chattogram</a></td>
  <td nowrap="nowrap"><b>26 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277977.html" title="view the scorecard for this row">Test # 2436</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56658.html" class="data-link">Chattogram</a></td>
  <td nowrap="nowrap"><b>26 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277977.html" title="view the scorecard for this row">Test # 2436</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td>13*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56658.html" class="data-link">Chattogram</a></td>
  <td nowrap="nowrap"><b>26 Nov 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277977.html" title="view the scorecard for this row">Test # 2436</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">76</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>4 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277978.html" title="view the scorecard for this row">Test # 2439</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>1</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>4 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277978.html" title="view the scorecard for this row">Test # 2439</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>1</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>4 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277978.html" title="view the scorecard for this row">Test # 2439</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>4 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288310.html" title="view the scorecard for this row">Test # 2453</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>5</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>4 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288310.html" title="view the scorecard for this row">Test # 2453</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>4 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288310.html" title="view the scorecard for this row">Test # 2453</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>4.0</td>
  <td>7</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>12 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288311.html" title="view the scorecard for this row">Test # 2455</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">36</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>12 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288311.html" title="view the scorecard for this row">Test # 2455</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>12 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288311.html" title="view the scorecard for this row">Test # 2455</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">196</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>12 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288311.html" title="view the scorecard for this row">Test # 2455</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>2</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>21 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288312.html" title="view the scorecard for this row">Test # 2458</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">67</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>21 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288312.html" title="view the scorecard for this row">Test # 2458</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>21 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288312.html" title="view the scorecard for this row">Test # 2458</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">55</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>21 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288312.html" title="view the scorecard for this row">Test # 2458</a></td>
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
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>16 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1320953.html" title="view the scorecard for this row">Test # 2472</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">119</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>16 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1320953.html" title="view the scorecard for this row">Test # 2472</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>9</td>
  <td>0</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>16 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1320953.html" title="view the scorecard for this row">Test # 2472</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">55</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>16 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1320953.html" title="view the scorecard for this row">Test # 2472</a></td>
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
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>24 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1320954.html" title="view the scorecard for this row">Test # 2473</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>24 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1320954.html" title="view the scorecard for this row">Test # 2473</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>6</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>24 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1320954.html" title="view the scorecard for this row">Test # 2473</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">81</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>24 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1320954.html" title="view the scorecard for this row">Test # 2473</a></td>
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
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>1 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330871.html" title="view the scorecard for this row">Test # 2478</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">136</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>1 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330871.html" title="view the scorecard for this row">Test # 2478</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>1 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330871.html" title="view the scorecard for this row">Test # 2478</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">4</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>1 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330871.html" title="view the scorecard for this row">Test # 2478</a></td>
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
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>9 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330872.html" title="view the scorecard for this row">Test # 2480</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">75</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>9 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330872.html" title="view the scorecard for this row">Test # 2480</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>9 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330872.html" title="view the scorecard for this row">Test # 2480</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">1</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58986.html" class="data-link">Multan</a></td>
  <td nowrap="nowrap"><b>9 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330872.html" title="view the scorecard for this row">Test # 2480</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">78</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>17 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330873.html" title="view the scorecard for this row">Test # 2483</a></td>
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
  <td nowrap="nowrap"><b>17 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330873.html" title="view the scorecard for this row">Test # 2483</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">54</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>17 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330873.html" title="view the scorecard for this row">Test # 2483</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>17 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1330873.html" title="view the scorecard for this row">Test # 2483</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">161</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>26 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339609.html" title="view the scorecard for this row">Test # 2486</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>4.0</td>
  <td>11</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>26 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339609.html" title="view the scorecard for this row">Test # 2486</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">14</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>26 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339609.html" title="view the scorecard for this row">Test # 2486</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>26 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339609.html" title="view the scorecard for this row">Test # 2486</a></td>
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
  <td nowrap="nowrap"><b>2 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339610.html" title="view the scorecard for this row">Test # 2487</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>2 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339610.html" title="view the scorecard for this row">Test # 2487</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>2 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339610.html" title="view the scorecard for this row">Test # 2487</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">27</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>2 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1339610.html" title="view the scorecard for this row">Test # 2487</a></td>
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
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>16 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1385685.html" title="view the scorecard for this row">Test # 2511</a></td>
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
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>16 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1385685.html" title="view the scorecard for this row">Test # 2511</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>16 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1385685.html" title="view the scorecard for this row">Test # 2511</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">24</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>16 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1385685.html" title="view the scorecard for this row">Test # 2511</a></td>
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
  <td class="left"><a href="/ci/content/ground/59308.html" class="data-link">Colombo (SSC)</a></td>
  <td nowrap="nowrap"><b>24 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1385686.html" title="view the scorecard for this row">Test # 2514</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">39</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59308.html" class="data-link">Colombo (SSC)</a></td>
  <td nowrap="nowrap"><b>24 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1385686.html" title="view the scorecard for this row">Test # 2514</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59308.html" class="data-link">Colombo (SSC)</a></td>
  <td nowrap="nowrap"><b>24 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1385686.html" title="view the scorecard for this row">Test # 2514</a></td>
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
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>14 Dec 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1375842.html" title="view the scorecard for this row">Test # 2518</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">21</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>14 Dec 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1375842.html" title="view the scorecard for this row">Test # 2518</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>14 Dec 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1375842.html" title="view the scorecard for this row">Test # 2518</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">14</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>14 Dec 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1375842.html" title="view the scorecard for this row">Test # 2518</a></td>
 </tr>
</tbody>
</table>

<div id="engine-dd-view" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Change allround view</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround">Career summary</a></li>
  <div class="engine-dd-sep"></div>
  <li><b>Innings by innings list</b></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=match">Match by match list</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=cumulative">Cumulative averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=reverse_cumulative">Reverse cumulative</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=series">Series averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=tour">Tour averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=ground">Ground averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=results">Match results</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=awards_match">Match awards</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=awards_series">Series awards</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-menu" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Return to main menus</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/348144.html?class=1;type=allround;view=innings">Return to the query menu</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;type=allround">Return to cleared query menu</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/stats">Statsguru main menu</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-type" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Change analysis type</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=batting;view=innings">Batting analysis</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=bowling;view=innings">Bowling analysis</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/348144.html?class=1;template=results;type=fielding;view=innings">Fielding analysis</a></li>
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
<table class="engineTable" style="margin:0px;">
 <tbody><tr class="data2">
  <td class="left">
   <b>Statsguru includes the following current or recent Test matches:</b>
  </td>
 </tr>
 <tr class="data2">
  <td class="left">
Australia v Pakistan at Perth, ICC World Test Championship 1st Test, Dec 14-17, 2023
[<a href="/ci/engine/match/1375842.html">Test # 2518</a>]<br>
  </td>
 </tr>
 <tr class="data2">
  <td class="left">
Bangladesh v New Zealand at Mirpur, ICC World Test Championship 2nd Test, Dec 6-9, 2023
[<a href="/ci/engine/match/1395704.html">Test # 2517</a>]<br>
  </td>
 </tr>
 <tr class="data2">
  <td class="left">
Bangladesh v New Zealand at Sylhet, ICC World Test Championship 1st Test, Nov 28-Dec 2, 2023
[<a href="/ci/engine/match/1395703.html">Test # 2516</a>]<br>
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
          <td width="53" align="center"><a href="/ci/engine/player/348144.html?class=1;template=results;type=allround;view=innings;wrappertype=print" target="_top"><img src="https://i.imgci.com/espncricinfo/ciPhoto_print-bttn.jpg" alt="Print this page" width="53" height="20" border="0" align="absmiddle" title="Print this page"></a></td>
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
                child: Text('Innings by innings list Tests:',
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
