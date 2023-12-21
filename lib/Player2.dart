import 'package:flutter/material.dart';
import 'package:html/parser.dart' as htmlParser;
import 'package:html/dom.dart' as htmlDom;
import 'package:intl/intl.dart';

class player2 extends StatefulWidget {
  const player2({super.key});

  @override
  State<player2> createState() => _player2State();
}

class _player2State extends State<player2> {
  List<Map<String, String>> scoreData = [];
  bool loading = true;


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
    String htmlContent = ''' 
    <div class="pnl650M" style="width:630px; padding:5px 9px 5px 9px;">
<form action="" style="margin:0px; padding:0px;">
 <div class="srstabHldr" style="width:630px;font-size:11px;margin-bottom:5px;">
 	<ul id="statsTab" class="gryTab">

  <li class="">
   <a href="/ci/engine/player/253802.html?class=1;template=results;type=allround;view=innings">Tests (2011 - 2023)</a>
  </li>
  <li class="current">
   <a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=innings">ODIs (2008 - 2023/24)</a>
  </li>
  <li class="">
   <a href="/ci/engine/player/253802.html?class=3;template=results;type=allround;view=innings">T20Is (2010 - 2022/23)</a>
  </li>
</ul>
    <select name="classselect" class="guruDropdown" size="1" onchange="javascript:location=this.form.classselect.options[this.form.classselect.selectedIndex].value;" style="vertical-align: middle">
     <option value="" selected="">- other -</option>
     <option value="/ci/engine/player/253802.html?class=11;template=results;type=allround;view=innings">All Test/ODI/T20I</option>
     <option value="/ci/engine/player/253802.html?class=20;template=results;type=allround;view=innings">Youth Tests</option>
     <option value="/ci/engine/player/253802.html?class=21;template=results;type=allround;view=innings">Youth ODIs</option>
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
<a href="/ci/engine/player/253802.html?class=2;type=allround;view=innings"><img src="http://i.imgci.com/espncricinfo/dblBakArwB.gif" width="9" height="7" border="0" style="vertical-align: bottom; margin: 0px 7px 3px 0px;" alt="">Return to query menu</a><br><a href="/ci/engine/player/253802.html?class=2;type=allround"><img src="http://i.imgci.com/espncricinfo/dblBakArwW.gif" width="9" height="7" border="0" style="vertical-align: bottom; margin: 0px 7px 3px 0px;" alt="">Cleared query menu</a><br>  </td>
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
  <td class="left" nowrap="nowrap">2008-2023</td>
  <td>292</td>
  <td>13848</td>
  <td class="padAst">183</td>
  <td>58.67</td>
  <td>50</td>
  <td>5</td>
  <td>1/13</td>
  <td>136.00</td>
  <td>0</td>
  <td>151</td>
  <td>0</td>
  <td nowrap="nowrap">-77.32</td>
  <td style="white-space: nowrap;"><a href="/ci/content/player/253802.html" title="view the player profile">Profile</a></td>
 </tr>
</tbody>
</table>

<table class="engineTable">
<caption>Innings by innings list</caption>
<thead>
 <tr class="headlinks">
  <th nowrap=""><a href="/ci/engine/player/253802.html?class=2;orderby=innings_number;template=results;type=allround;view=innings" class="black-link" title="sort by innings number in match">Inns</a></th>
  <th class="padAst" nowrap=""><a href="/ci/engine/player/253802.html?class=2;orderby=batted_score;template=results;type=allround;view=innings" class="black-link" title="sort by runs scored">Score</a></th>
  <th title="overs bowled" nowrap="">Overs</th>
  <th nowrap=""><a href="/ci/engine/player/253802.html?class=2;orderby=conceded;template=results;type=allround;view=innings" class="black-link" title="sort by runs conceded">Conc</a></th>
  <th nowrap=""><a href="/ci/engine/player/253802.html?class=2;orderby=wickets;template=results;type=allround;view=innings" title="sort by wickets taken" class="black-link">Wkts</a></th>
  <th nowrap=""><a href="/ci/engine/player/253802.html?class=2;orderby=caught;template=results;type=allround;view=innings" title="sort by catches taken" class="black-link">Ct</a></th>
  <th nowrap=""><a href="/ci/engine/player/253802.html?class=2;orderby=stumped;template=results;type=allround;view=innings" title="sort by stumpings made" class="black-link">St</a></th>
  <th nowrap=""></th>
  <th title="opposition team name" class="left" nowrap="">Opposition</th>
  <th title="ground played on" class="left" nowrap="">Ground</th>
  <th nowrap=""><a href="/ci/engine/player/253802.html?class=2;orderby=start;orderbyad=reverse;template=results;type=allround;view=innings" title="sort by start date" class="black-link">Start Date<img src="http://i.imgci.com/espncricinfo/blackArrowUp.gif" width="10" height="10" border="0" alt="Ascending" style="vertical-align: middle;"></a></th>
  <th></th>
 </tr>
</thead>
<tbody>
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
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>18 Aug 2008</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/343732.html" title="view the scorecard for this row">ODI # 2742</a></td>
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
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>18 Aug 2008</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/343732.html" title="view the scorecard for this row">ODI # 2742</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>20 Aug 2008</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/343733.html" title="view the scorecard for this row">ODI # 2745</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">37</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>20 Aug 2008</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/343733.html" title="view the scorecard for this row">ODI # 2745</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">25</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>24 Aug 2008</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/343734.html" title="view the scorecard for this row">ODI # 2750</a></td>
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
  <td nowrap="nowrap"><b>24 Aug 2008</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/343734.html" title="view the scorecard for this row">ODI # 2750</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>27 Aug 2008</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/366341.html" title="view the scorecard for this row">ODI # 2755</a></td>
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
  <td nowrap="nowrap"><b>27 Aug 2008</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/366341.html" title="view the scorecard for this row">ODI # 2755</a></td>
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
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>29 Aug 2008</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/343736.html" title="view the scorecard for this row">ODI # 2756</a></td>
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
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>29 Aug 2008</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/343736.html" title="view the scorecard for this row">ODI # 2756</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>2*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>14 Sep 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/403383.html" title="view the scorecard for this row">ODI # 2889</a></td>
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
  <td nowrap="nowrap"><b>14 Sep 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/403383.html" title="view the scorecard for this row">ODI # 2889</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>21</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>26 Sep 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/415278.html" title="view the scorecard for this row">ODI # 2898</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>26 Sep 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/415278.html" title="view the scorecard for this row">ODI # 2898</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>28 Sep 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/415281.html" title="view the scorecard for this row">ODI # 2901</a></td>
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
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>28 Sep 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/415281.html" title="view the scorecard for this row">ODI # 2901</a></td>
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
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>30 Sep 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/415284.html" title="view the scorecard for this row">ODI # 2904</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>30 Sep 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/415284.html" title="view the scorecard for this row">ODI # 2904</a></td>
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
  <td class="left"><a href="/ci/content/ground/58516.html" class="data-link">Vadodara</a></td>
  <td nowrap="nowrap"><b>25 Oct 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/416236.html" title="view the scorecard for this row">ODI # 2913</a></td>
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
  <td class="left"><a href="/ci/content/ground/58516.html" class="data-link">Vadodara</a></td>
  <td nowrap="nowrap"><b>25 Oct 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/416236.html" title="view the scorecard for this row">ODI # 2913</a></td>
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
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>2 Nov 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/416239.html" title="view the scorecard for this row">ODI # 2919</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>2 Nov 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/416239.html" title="view the scorecard for this row">ODI # 2919</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58401.html" class="data-link">Rajkot</a></td>
  <td nowrap="nowrap"><b>15 Dec 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/430886.html" title="view the scorecard for this row">ODI # 2932</a></td>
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
  <td class="left"><a href="/ci/content/ground/58401.html" class="data-link">Rajkot</a></td>
  <td nowrap="nowrap"><b>15 Dec 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/430886.html" title="view the scorecard for this row">ODI # 2932</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>18 Dec 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/430887.html" title="view the scorecard for this row">ODI # 2933</a></td>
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
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>18 Dec 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/430887.html" title="view the scorecard for this row">ODI # 2933</a></td>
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
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>24 Dec 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/430889.html" title="view the scorecard for this row">ODI # 2935</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">107</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>24 Dec 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/430889.html" title="view the scorecard for this row">ODI # 2935</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>27 Dec 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/430890.html" title="view the scorecard for this row">ODI # 2936</a></td>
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
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>27 Dec 2009</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/430890.html" title="view the scorecard for this row">ODI # 2936</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>5 Jan 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/434259.html" title="view the scorecard for this row">ODI # 2938</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>5 Jan 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/434259.html" title="view the scorecard for this row">ODI # 2938</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>7 Jan 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/434260.html" title="view the scorecard for this row">ODI # 2939</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">91</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>7 Jan 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/434260.html" title="view the scorecard for this row">ODI # 2939</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>10 Jan 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/434262.html" title="view the scorecard for this row">ODI # 2941</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>71*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>10 Jan 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/434262.html" title="view the scorecard for this row">ODI # 2941</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>11 Jan 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/434263.html" title="view the scorecard for this row">ODI # 2942</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>11 Jan 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/434263.html" title="view the scorecard for this row">ODI # 2942</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>13 Jan 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/434264.html" title="view the scorecard for this row">ODI # 2943</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.4</td>
  <td>12</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>13 Jan 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/434264.html" title="view the scorecard for this row">ODI # 2943</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58162.html" class="data-link">Jaipur</a></td>
  <td nowrap="nowrap"><b>21 Feb 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/441827.html" title="view the scorecard for this row">ODI # 2961</a></td>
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
  <td class="left"><a href="/ci/content/ground/58162.html" class="data-link">Jaipur</a></td>
  <td nowrap="nowrap"><b>21 Feb 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/441827.html" title="view the scorecard for this row">ODI # 2961</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58119.html" class="data-link">Gwalior</a></td>
  <td nowrap="nowrap"><b>24 Feb 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/441828.html" title="view the scorecard for this row">ODI # 2962</a></td>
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
  <td class="left"><a href="/ci/content/ground/58119.html" class="data-link">Gwalior</a></td>
  <td nowrap="nowrap"><b>24 Feb 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/441828.html" title="view the scorecard for this row">ODI # 2962</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>11</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>27 Feb 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/441829.html" title="view the scorecard for this row">ODI # 2963</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>27 Feb 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/441829.html" title="view the scorecard for this row">ODI # 2963</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>28 May 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/452146.html" title="view the scorecard for this row">ODI # 2981</a></td>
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
  <td nowrap="nowrap"><b>28 May 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/452146.html" title="view the scorecard for this row">ODI # 2981</a></td>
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
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>30 May 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/452147.html" title="view the scorecard for this row">ODI # 2983</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>30 May 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/452147.html" title="view the scorecard for this row">ODI # 2983</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>3 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/452149.html" title="view the scorecard for this row">ODI # 2986</a></td>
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
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>3 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/452149.html" title="view the scorecard for this row">ODI # 2986</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">68</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>5 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/452150.html" title="view the scorecard for this row">ODI # 2988</a></td>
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
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>5 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/452150.html" title="view the scorecard for this row">ODI # 2988</a></td>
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
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>16 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/455232.html" title="view the scorecard for this row">ODI # 2993</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>16 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/455232.html" title="view the scorecard for this row">ODI # 2993</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>19 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/455234.html" title="view the scorecard for this row">ODI # 2996</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>19 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/455234.html" title="view the scorecard for this row">ODI # 2996</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>22 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/455236.html" title="view the scorecard for this row">ODI # 2999</a></td>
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
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>22 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/455236.html" title="view the scorecard for this row">ODI # 2999</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">28</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>24 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/455237.html" title="view the scorecard for this row">ODI # 3001</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>16</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>24 Jun 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/455237.html" title="view the scorecard for this row">ODI # 3001</a></td>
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
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>16 Aug 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/456663.html" title="view the scorecard for this row">ODI # 3032</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>16 Aug 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/456663.html" title="view the scorecard for this row">ODI # 3032</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">8</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>25 Aug 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/456665.html" title="view the scorecard for this row">ODI # 3039</a></td>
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
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>25 Aug 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/456665.html" title="view the scorecard for this row">ODI # 3039</a></td>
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
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>28 Aug 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/456668.html" title="view the scorecard for this row">ODI # 3040</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">37</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>28 Aug 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/456668.html" title="view the scorecard for this row">ODI # 3040</a></td>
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
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>20 Oct 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/464529.html" title="view the scorecard for this row">ODI # 3060</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">118</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>20 Oct 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/464529.html" title="view the scorecard for this row">ODI # 3060</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">105</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58114.html" class="data-link">Guwahati</a></td>
  <td nowrap="nowrap"><b>28 Nov 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/467883.html" title="view the scorecard for this row">ODI # 3070</a></td>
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
  <td class="left"><a href="/ci/content/ground/58114.html" class="data-link">Guwahati</a></td>
  <td nowrap="nowrap"><b>28 Nov 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/467883.html" title="view the scorecard for this row">ODI # 3070</a></td>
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
  <td class="left"><a href="/ci/content/ground/58162.html" class="data-link">Jaipur</a></td>
  <td nowrap="nowrap"><b>1 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/467884.html" title="view the scorecard for this row">ODI # 3072</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">64</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58162.html" class="data-link">Jaipur</a></td>
  <td nowrap="nowrap"><b>1 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/467884.html" title="view the scorecard for this row">ODI # 3072</a></td>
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
  <td class="left"><a href="/ci/content/ground/58516.html" class="data-link">Vadodara</a></td>
  <td nowrap="nowrap"><b>4 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/467885.html" title="view the scorecard for this row">ODI # 3074</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>63*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58516.html" class="data-link">Vadodara</a></td>
  <td nowrap="nowrap"><b>4 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/467885.html" title="view the scorecard for this row">ODI # 3074</a></td>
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
  <td nowrap="nowrap"><b>7 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/467886.html" title="view the scorecard for this row">ODI # 3076</a></td>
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
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>7 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/467886.html" title="view the scorecard for this row">ODI # 3076</a></td>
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
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>10 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/467887.html" title="view the scorecard for this row">ODI # 3077</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">2</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>10 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/467887.html" title="view the scorecard for this row">ODI # 3077</a></td>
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
  <td class="left"><a href="/ci/content/ground/59089.html" class="data-link">Durban</a></td>
  <td nowrap="nowrap"><b>12 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/463150.html" title="view the scorecard for this row">ODI # 3079</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">54</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59089.html" class="data-link">Durban</a></td>
  <td nowrap="nowrap"><b>12 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/463150.html" title="view the scorecard for this row">ODI # 3079</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>15 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/463151.html" title="view the scorecard for this row">ODI # 3080</a></td>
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
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>15 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/463151.html" title="view the scorecard for this row">ODI # 3080</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>18 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/463152.html" title="view the scorecard for this row">ODI # 3082</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>18 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/463152.html" title="view the scorecard for this row">ODI # 3082</a></td>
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
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>21 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/463153.html" title="view the scorecard for this row">ODI # 3084</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>87*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>21 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/463153.html" title="view the scorecard for this row">ODI # 3084</a></td>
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
  <td nowrap="nowrap"><b>23 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/463154.html" title="view the scorecard for this row">ODI # 3087</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">2</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>23 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/463154.html" title="view the scorecard for this row">ODI # 3087</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>100*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>19 Feb 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433558.html" title="view the scorecard for this row">ODI # 3100</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>19 Feb 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433558.html" title="view the scorecard for this row">ODI # 3100</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">8</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>27 Feb 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433568.html" title="view the scorecard for this row">ODI # 3110</a></td>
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
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>27 Feb 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433568.html" title="view the scorecard for this row">ODI # 3110</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/29.html" class="data-link">Ireland</a></td>
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>6 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433578.html" title="view the scorecard for this row">ODI # 3121</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/29.html" class="data-link">Ireland</a></td>
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>6 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433578.html" title="view the scorecard for this row">ODI # 3121</a></td>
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
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>9 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433582.html" title="view the scorecard for this row">ODI # 3124</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">12</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>9 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433582.html" title="view the scorecard for this row">ODI # 3124</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>12 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433586.html" title="view the scorecard for this row">ODI # 3128</a></td>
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
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>12 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433586.html" title="view the scorecard for this row">ODI # 3128</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">59</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>20 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433599.html" title="view the scorecard for this row">ODI # 3141</a></td>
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
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>20 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433599.html" title="view the scorecard for this row">ODI # 3141</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>6</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>24 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433601.html" title="view the scorecard for this row">ODI # 3143</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>24 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433601.html" title="view the scorecard for this row">ODI # 3143</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>30 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433605.html" title="view the scorecard for this row">ODI # 3147</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>30 Mar 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433605.html" title="view the scorecard for this row">ODI # 3147</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>6</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>2 Apr 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433606.html" title="view the scorecard for this row">ODI # 3148</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">35</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>2 Apr 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/433606.html" title="view the scorecard for this row">ODI # 3148</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>16</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>6 Jun 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/489221.html" title="view the scorecard for this row">ODI # 3159</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">2</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>6 Jun 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/489221.html" title="view the scorecard for this row">ODI # 3159</a></td>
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
  <td nowrap="nowrap"><b>8 Jun 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/489222.html" title="view the scorecard for this row">ODI # 3160</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">81</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>8 Jun 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/489222.html" title="view the scorecard for this row">ODI # 3160</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>7</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208543.html" class="data-link">North Sound</a></td>
  <td nowrap="nowrap"><b>11 Jun 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/489223.html" title="view the scorecard for this row">ODI # 3161</a></td>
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
  <td class="left"><a href="/ci/content/ground/208543.html" class="data-link">North Sound</a></td>
  <td nowrap="nowrap"><b>11 Jun 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/489223.html" title="view the scorecard for this row">ODI # 3161</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208543.html" class="data-link">North Sound</a></td>
  <td nowrap="nowrap"><b>13 Jun 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/489224.html" title="view the scorecard for this row">ODI # 3162</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208543.html" class="data-link">North Sound</a></td>
  <td nowrap="nowrap"><b>13 Jun 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/489224.html" title="view the scorecard for this row">ODI # 3162</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>16 Jun 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/489225.html" title="view the scorecard for this row">ODI # 3163</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>13</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>16 Jun 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/489225.html" title="view the scorecard for this row">ODI # 3163</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56901.html" class="data-link">Chester-le-Street</a></td>
  <td nowrap="nowrap"><b>3 Sep 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/474477.html" title="view the scorecard for this row">ODI # 3186</a></td>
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
  <td class="left"><a href="/ci/content/ground/56901.html" class="data-link">Chester-le-Street</a></td>
  <td nowrap="nowrap"><b>3 Sep 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/474477.html" title="view the scorecard for this row">ODI # 3186</a></td>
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
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>6 Sep 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/474478.html" title="view the scorecard for this row">ODI # 3187</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>22</td>
  <td>0</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>6 Sep 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/474478.html" title="view the scorecard for this row">ODI # 3187</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>9 Sep 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/474479.html" title="view the scorecard for this row">ODI # 3189</a></td>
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
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>9 Sep 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/474479.html" title="view the scorecard for this row">ODI # 3189</a></td>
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
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>11 Sep 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/474480.html" title="view the scorecard for this row">ODI # 3191</a></td>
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
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>11 Sep 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/474480.html" title="view the scorecard for this row">ODI # 3191</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>16 Sep 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/474481.html" title="view the scorecard for this row">ODI # 3195</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>6.0</td>
  <td>44</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>16 Sep 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/474481.html" title="view the scorecard for this row">ODI # 3195</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">37</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58142.html" class="data-link">Hyderabad</a></td>
  <td nowrap="nowrap"><b>14 Oct 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/521218.html" title="view the scorecard for this row">ODI # 3199</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>11</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58142.html" class="data-link">Hyderabad</a></td>
  <td nowrap="nowrap"><b>14 Oct 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/521218.html" title="view the scorecard for this row">ODI # 3199</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>5.0</td>
  <td>18</td>
  <td>0</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>17 Oct 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/521219.html" title="view the scorecard for this row">ODI # 3201</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>112*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>17 Oct 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/521219.html" title="view the scorecard for this row">ODI # 3201</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>20</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>20 Oct 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/521220.html" title="view the scorecard for this row">ODI # 3205</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">35</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>20 Oct 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/521220.html" title="view the scorecard for this row">ODI # 3205</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>4.0</td>
  <td>14</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>23 Oct 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/521221.html" title="view the scorecard for this row">ODI # 3207</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>86*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>23 Oct 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/521221.html" title="view the scorecard for this row">ODI # 3207</a></td>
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
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>25 Oct 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/521222.html" title="view the scorecard for this row">ODI # 3210</a></td>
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
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>25 Oct 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/521222.html" title="view the scorecard for this row">ODI # 3210</a></td>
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
  <td class="left"><a href="/ci/content/ground/58027.html" class="data-link">Cuttack</a></td>
  <td nowrap="nowrap"><b>29 Nov 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/536929.html" title="view the scorecard for this row">ODI # 3217</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58027.html" class="data-link">Cuttack</a></td>
  <td nowrap="nowrap"><b>29 Nov 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/536929.html" title="view the scorecard for this row">ODI # 3217</a></td>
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
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>2 Dec 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/536930.html" title="view the scorecard for this row">ODI # 3219</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">117</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>2 Dec 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/536930.html" title="view the scorecard for this row">ODI # 3219</a></td>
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
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>5 Dec 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/536931.html" title="view the scorecard for this row">ODI # 3221</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">20</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>5 Dec 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/536931.html" title="view the scorecard for this row">ODI # 3221</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>23*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>8 Dec 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/536932.html" title="view the scorecard for this row">ODI # 3223</a></td>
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
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>8 Dec 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/536932.html" title="view the scorecard for this row">ODI # 3223</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">80</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>11 Dec 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/536933.html" title="view the scorecard for this row">ODI # 3224</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>11</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>11 Dec 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/536933.html" title="view the scorecard for this row">ODI # 3224</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>4</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>5 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518956.html" title="view the scorecard for this row">ODI # 3231</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>5 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518956.html" title="view the scorecard for this row">ODI # 3231</a></td>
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
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>8 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518957.html" title="view the scorecard for this row">ODI # 3233</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">77</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>8 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518957.html" title="view the scorecard for this row">ODI # 3233</a></td>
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
  <td nowrap="nowrap"><b>12 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518959.html" title="view the scorecard for this row">ODI # 3237</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>12 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518959.html" title="view the scorecard for this row">ODI # 3237</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>14 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518960.html" title="view the scorecard for this row">ODI # 3239</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>14 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518960.html" title="view the scorecard for this row">ODI # 3239</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>19 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518962.html" title="view the scorecard for this row">ODI # 3244</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">12</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>19 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518962.html" title="view the scorecard for this row">ODI # 3244</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>14</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518963.html" title="view the scorecard for this row">ODI # 3246</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518963.html" title="view the scorecard for this row">ODI # 3246</a></td>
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
  <td nowrap="nowrap"><b>26 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518965.html" title="view the scorecard for this row">ODI # 3250</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>26 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518965.html" title="view the scorecard for this row">ODI # 3250</a></td>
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
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>28 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518966.html" title="view the scorecard for this row">ODI # 3251</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>133*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>28 Feb 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/518966.html" title="view the scorecard for this row">ODI # 3251</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">108</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>13 Mar 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/535795.html" title="view the scorecard for this row">ODI # 3259</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>13 Mar 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/535795.html" title="view the scorecard for this row">ODI # 3259</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>16 Mar 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/535797.html" title="view the scorecard for this row">ODI # 3261</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>16 Mar 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/535797.html" title="view the scorecard for this row">ODI # 3261</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>18 Mar 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/535798.html" title="view the scorecard for this row">ODI # 3263</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">183</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>18 Mar 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/535798.html" title="view the scorecard for this row">ODI # 3263</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">106</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/434210.html" class="data-link">Hambantota</a></td>
  <td nowrap="nowrap"><b>21 Jul 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/564781.html" title="view the scorecard for this row">ODI # 3291</a></td>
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
  <td class="left"><a href="/ci/content/ground/434210.html" class="data-link">Hambantota</a></td>
  <td nowrap="nowrap"><b>21 Jul 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/564781.html" title="view the scorecard for this row">ODI # 3291</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/434210.html" class="data-link">Hambantota</a></td>
  <td nowrap="nowrap"><b>24 Jul 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/564782.html" title="view the scorecard for this row">ODI # 3292</a></td>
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
  <td class="left"><a href="/ci/content/ground/434210.html" class="data-link">Hambantota</a></td>
  <td nowrap="nowrap"><b>24 Jul 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/564782.html" title="view the scorecard for this row">ODI # 3292</a></td>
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
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>28 Jul 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/564783.html" title="view the scorecard for this row">ODI # 3293</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>28 Jul 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/564783.html" title="view the scorecard for this row">ODI # 3293</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>7</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>31 Jul 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/564784.html" title="view the scorecard for this row">ODI # 3294</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>128*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>31 Jul 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/564784.html" title="view the scorecard for this row">ODI # 3294</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>4 Aug 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/564785.html" title="view the scorecard for this row">ODI # 3295</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>3</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>4 Aug 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/564785.html" title="view the scorecard for this row">ODI # 3295</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>30 Dec 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/589308.html" title="view the scorecard for this row">ODI # 3314</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.5</td>
  <td>21</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>30 Dec 2012</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/589308.html" title="view the scorecard for this row">ODI # 3314</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>3 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/589309.html" title="view the scorecard for this row">ODI # 3315</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">6</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>3 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/589309.html" title="view the scorecard for this row">ODI # 3315</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>6 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/589310.html" title="view the scorecard for this row">ODI # 3316</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>6 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/589310.html" title="view the scorecard for this row">ODI # 3316</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>9</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/377285.html" class="data-link">Rajkot</a></td>
  <td nowrap="nowrap"><b>11 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/565812.html" title="view the scorecard for this row">ODI # 3318</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/377285.html" class="data-link">Rajkot</a></td>
  <td nowrap="nowrap"><b>11 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/565812.html" title="view the scorecard for this row">ODI # 3318</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">37</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58230.html" class="data-link">Kochi</a></td>
  <td nowrap="nowrap"><b>15 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/565813.html" title="view the scorecard for this row">ODI # 3320</a></td>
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
  <td class="left"><a href="/ci/content/ground/58230.html" class="data-link">Kochi</a></td>
  <td nowrap="nowrap"><b>15 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/565813.html" title="view the scorecard for this row">ODI # 3320</a></td>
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
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>19 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/565814.html" title="view the scorecard for this row">ODI # 3322</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>19 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/565814.html" title="view the scorecard for this row">ODI # 3322</a></td>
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
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>23 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/565815.html" title="view the scorecard for this row">ODI # 3327</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">26</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>23 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/565815.html" title="view the scorecard for this row">ODI # 3327</a></td>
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
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>27 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/565816.html" title="view the scorecard for this row">ODI # 3329</a></td>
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
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>27 Jan 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/565816.html" title="view the scorecard for this row">ODI # 3329</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>6 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/578614.html" title="view the scorecard for this row">ODI # 3363</a></td>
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
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>6 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/578614.html" title="view the scorecard for this row">ODI # 3363</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>4.0</td>
  <td>26</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>11 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/578619.html" title="view the scorecard for this row">ODI # 3368</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>11 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/578619.html" title="view the scorecard for this row">ODI # 3368</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>11</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>15 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/578623.html" title="view the scorecard for this row">ODI # 3372</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>22*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>15 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/578623.html" title="view the scorecard for this row">ODI # 3372</a></td>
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
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>20 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566947.html" title="view the scorecard for this row">ODI # 3376</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>58*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>20 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566947.html" title="view the scorecard for this row">ODI # 3376</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>23 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566948.html" title="view the scorecard for this row">ODI # 3377</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>23 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566948.html" title="view the scorecard for this row">ODI # 3377</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>30 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/597924.html" title="view the scorecard for this row">ODI # 3380</a></td>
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
  <td nowrap="nowrap"><b>30 Jun 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/597924.html" title="view the scorecard for this row">ODI # 3380</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>9</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>2 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/597925.html" title="view the scorecard for this row">ODI # 3382</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">2</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>2 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/597925.html" title="view the scorecard for this row">ODI # 3382</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">102</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>5 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/597926.html" title="view the scorecard for this row">ODI # 3383</a></td>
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
  <td nowrap="nowrap"><b>5 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/597926.html" title="view the scorecard for this row">ODI # 3383</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>9 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/597928.html" title="view the scorecard for this row">ODI # 3387</a></td>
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
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>9 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/597928.html" title="view the scorecard for this row">ODI # 3387</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>17</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>11 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/597929.html" title="view the scorecard for this row">ODI # 3388</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">2</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>11 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/597929.html" title="view the scorecard for this row">ODI # 3388</a></td>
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
  <td nowrap="nowrap"><b>24 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/643665.html" title="view the scorecard for this row">ODI # 3395</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">115</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>24 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/643665.html" title="view the scorecard for this row">ODI # 3395</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>26 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/643667.html" title="view the scorecard for this row">ODI # 3397</a></td>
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
  <td nowrap="nowrap"><b>26 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/643667.html" title="view the scorecard for this row">ODI # 3397</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>7</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>28 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/643669.html" title="view the scorecard for this row">ODI # 3399</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59545.html" class="data-link">Harare</a></td>
  <td nowrap="nowrap"><b>28 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/643669.html" title="view the scorecard for this row">ODI # 3399</a></td>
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
  <td nowrap="nowrap"><b>1 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/643675.html" title="view the scorecard for this row">ODI # 3402</a></td>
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
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>1 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/643675.html" title="view the scorecard for this row">ODI # 3402</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>3 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/643677.html" title="view the scorecard for this row">ODI # 3403</a></td>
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
  <td class="left"><a href="/ci/content/ground/59537.html" class="data-link">Bulawayo</a></td>
  <td nowrap="nowrap"><b>3 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/643677.html" title="view the scorecard for this row">ODI # 3403</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>12</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>13 Oct 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647249.html" title="view the scorecard for this row">ODI # 3419</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">61</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>13 Oct 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647249.html" title="view the scorecard for this row">ODI # 3419</a></td>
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
  <td class="left"><a href="/ci/content/ground/58162.html" class="data-link">Jaipur</a></td>
  <td nowrap="nowrap"><b>16 Oct 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647251.html" title="view the scorecard for this row">ODI # 3420</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>100*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58162.html" class="data-link">Jaipur</a></td>
  <td nowrap="nowrap"><b>16 Oct 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647251.html" title="view the scorecard for this row">ODI # 3420</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">68</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>19 Oct 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647253.html" title="view the scorecard for this row">ODI # 3421</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>18</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>19 Oct 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647253.html" title="view the scorecard for this row">ODI # 3421</a></td>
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
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>23 Oct 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647255.html" title="view the scorecard for this row">ODI # 3422</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>23 Oct 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647255.html" title="view the scorecard for this row">ODI # 3422</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>15</td>
  <td>0</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>30 Oct 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647259.html" title="view the scorecard for this row">ODI # 3424</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>115*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>30 Oct 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647259.html" title="view the scorecard for this row">ODI # 3424</a></td>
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
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>2 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647261.html" title="view the scorecard for this row">ODI # 3428</a></td>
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
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>2 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/647261.html" title="view the scorecard for this row">ODI # 3428</a></td>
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
  <td class="left"><a href="/ci/content/ground/58230.html" class="data-link">Kochi</a></td>
  <td nowrap="nowrap"><b>21 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/676529.html" title="view the scorecard for this row">ODI # 3436</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">86</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58230.html" class="data-link">Kochi</a></td>
  <td nowrap="nowrap"><b>21 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/676529.html" title="view the scorecard for this row">ODI # 3436</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">99</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>24 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/676531.html" title="view the scorecard for this row">ODI # 3437</a></td>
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
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>24 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/676531.html" title="view the scorecard for this row">ODI # 3437</a></td>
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
  <td class="left"><a href="/ci/content/ground/58204.html" class="data-link">Kanpur</a></td>
  <td nowrap="nowrap"><b>27 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/676533.html" title="view the scorecard for this row">ODI # 3439</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58204.html" class="data-link">Kanpur</a></td>
  <td nowrap="nowrap"><b>27 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/676533.html" title="view the scorecard for this row">ODI # 3439</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>15</td>
  <td>1</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>5 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648651.html" title="view the scorecard for this row">ODI # 3442</a></td>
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
  <td nowrap="nowrap"><b>5 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648651.html" title="view the scorecard for this row">ODI # 3442</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>17</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59089.html" class="data-link">Durban</a></td>
  <td nowrap="nowrap"><b>8 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648653.html" title="view the scorecard for this row">ODI # 3443</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59089.html" class="data-link">Durban</a></td>
  <td nowrap="nowrap"><b>8 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648653.html" title="view the scorecard for this row">ODI # 3443</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>11 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648655.html" title="view the scorecard for this row">ODI # 3444</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>22</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>11 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648655.html" title="view the scorecard for this row">ODI # 3444</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>13</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58857.html" class="data-link">Napier</a></td>
  <td nowrap="nowrap"><b>19 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667641.html" title="view the scorecard for this row">ODI # 3456</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">123</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58857.html" class="data-link">Napier</a></td>
  <td nowrap="nowrap"><b>19 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667641.html" title="view the scorecard for this row">ODI # 3456</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>12</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>22 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667643.html" title="view the scorecard for this row">ODI # 3458</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">78</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>22 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667643.html" title="view the scorecard for this row">ODI # 3458</a></td>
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
  <td class="left"><a href="/ci/content/ground/58792.html" class="data-link">Auckland</a></td>
  <td nowrap="nowrap"><b>25 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667645.html" title="view the scorecard for this row">ODI # 3462</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">6</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58792.html" class="data-link">Auckland</a></td>
  <td nowrap="nowrap"><b>25 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667645.html" title="view the scorecard for this row">ODI # 3462</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>28 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667647.html" title="view the scorecard for this row">ODI # 3465</a></td>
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
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>28 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667647.html" title="view the scorecard for this row">ODI # 3465</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>7.0</td>
  <td>36</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58899.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>31 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667649.html" title="view the scorecard for this row">ODI # 3467</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58899.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>31 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667649.html" title="view the scorecard for this row">ODI # 3467</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.1</td>
  <td>6</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56667.html" class="data-link">Fatullah</a></td>
  <td nowrap="nowrap"><b>26 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/710293.html" title="view the scorecard for this row">ODI # 3474</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56667.html" class="data-link">Fatullah</a></td>
  <td nowrap="nowrap"><b>26 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/710293.html" title="view the scorecard for this row">ODI # 3474</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/56667.html" class="data-link">Fatullah</a></td>
  <td nowrap="nowrap"><b>28 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/710297.html" title="view the scorecard for this row">ODI # 3476</a></td>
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
  <td class="left"><a href="/ci/content/ground/56667.html" class="data-link">Fatullah</a></td>
  <td nowrap="nowrap"><b>28 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/710297.html" title="view the scorecard for this row">ODI # 3476</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>2 Mar 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/710301.html" title="view the scorecard for this row">ODI # 3479</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>2 Mar 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/710301.html" title="view the scorecard for this row">ODI # 3479</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>5 Mar 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/710307.html" title="view the scorecard for this row">ODI # 3483</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>5 Mar 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/710307.html" title="view the scorecard for this row">ODI # 3483</a></td>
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
  <td nowrap="nowrap"><b>27 Aug 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667723.html" title="view the scorecard for this row">ODI # 3517</a></td>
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
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>27 Aug 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667723.html" title="view the scorecard for this row">ODI # 3517</a></td>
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
  <td nowrap="nowrap"><b>30 Aug 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667725.html" title="view the scorecard for this row">ODI # 3520</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>30 Aug 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667725.html" title="view the scorecard for this row">ODI # 3520</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>2 Sep 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667727.html" title="view the scorecard for this row">ODI # 3523</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>1*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>2 Sep 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667727.html" title="view the scorecard for this row">ODI # 3523</a></td>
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
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>5 Sep 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667729.html" title="view the scorecard for this row">ODI # 3525</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>5 Sep 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/667729.html" title="view the scorecard for this row">ODI # 3525</a></td>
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
  <td class="left"><a href="/ci/content/ground/58230.html" class="data-link">Kochi</a></td>
  <td nowrap="nowrap"><b>8 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/770121.html" title="view the scorecard for this row">ODI # 3531</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">2</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58230.html" class="data-link">Kochi</a></td>
  <td nowrap="nowrap"><b>8 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/770121.html" title="view the scorecard for this row">ODI # 3531</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">62</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>11 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/770123.html" title="view the scorecard for this row">ODI # 3533</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>20</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>11 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/770123.html" title="view the scorecard for this row">ODI # 3533</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">127</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>17 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/770127.html" title="view the scorecard for this row">ODI # 3535</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>14</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>17 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/770127.html" title="view the scorecard for this row">ODI # 3535</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58027.html" class="data-link">Cuttack</a></td>
  <td nowrap="nowrap"><b>2 Nov 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/792289.html" title="view the scorecard for this row">ODI # 3539</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>0.5</td>
  <td>6</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58027.html" class="data-link">Cuttack</a></td>
  <td nowrap="nowrap"><b>2 Nov 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/792289.html" title="view the scorecard for this row">ODI # 3539</a></td>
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
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>6 Nov 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/792291.html" title="view the scorecard for this row">ODI # 3540</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>6 Nov 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/792291.html" title="view the scorecard for this row">ODI # 3540</a></td>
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
  <td nowrap="nowrap"><b>9 Nov 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/792293.html" title="view the scorecard for this row">ODI # 3543</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58142.html" class="data-link">Hyderabad</a></td>
  <td nowrap="nowrap"><b>9 Nov 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/792293.html" title="view the scorecard for this row">ODI # 3543</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>13 Nov 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/792295.html" title="view the scorecard for this row">ODI # 3544</a></td>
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
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>13 Nov 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/792295.html" title="view the scorecard for this row">ODI # 3544</a></td>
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
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>16 Nov 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/792297.html" title="view the scorecard for this row">ODI # 3547</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>139*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>16 Nov 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/792297.html" title="view the scorecard for this row">ODI # 3547</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>18 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754749.html" title="view the scorecard for this row">ODI # 3582</a></td>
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
  <td nowrap="nowrap"><b>18 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754749.html" title="view the scorecard for this row">ODI # 3582</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>20 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754753.html" title="view the scorecard for this row">ODI # 3586</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>20 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754753.html" title="view the scorecard for this row">ODI # 3586</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>26 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754757.html" title="view the scorecard for this row">ODI # 3592</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>3*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>26 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754757.html" title="view the scorecard for this row">ODI # 3592</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">8</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>30 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754759.html" title="view the scorecard for this row">ODI # 3595</a></td>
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
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>30 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754759.html" title="view the scorecard for this row">ODI # 3595</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>15 Feb 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656405.html" title="view the scorecard for this row">ODI # 3602</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>15 Feb 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656405.html" title="view the scorecard for this row">ODI # 3602</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>22 Feb 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656423.html" title="view the scorecard for this row">ODI # 3610</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>22 Feb 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656423.html" title="view the scorecard for this row">ODI # 3610</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/27.html" class="data-link">U.A.E.</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>28 Feb 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656439.html" title="view the scorecard for this row">ODI # 3618</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>33*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/27.html" class="data-link">U.A.E.</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>28 Feb 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656439.html" title="view the scorecard for this row">ODI # 3618</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>6 Mar 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656453.html" title="view the scorecard for this row">ODI # 3625</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>6 Mar 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656453.html" title="view the scorecard for this row">ODI # 3625</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/29.html" class="data-link">Ireland</a></td>
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>10 Mar 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656465.html" title="view the scorecard for this row">ODI # 3631</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>44*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/29.html" class="data-link">Ireland</a></td>
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>10 Mar 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656465.html" title="view the scorecard for this row">ODI # 3631</a></td>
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
  <td class="left"><a href="/ci/content/ground/58792.html" class="data-link">Auckland</a></td>
  <td nowrap="nowrap"><b>14 Mar 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656475.html" title="view the scorecard for this row">ODI # 3636</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/9.html" class="data-link">Zimbabwe</a></td>
  <td class="left"><a href="/ci/content/ground/58792.html" class="data-link">Auckland</a></td>
  <td nowrap="nowrap"><b>14 Mar 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656475.html" title="view the scorecard for this row">ODI # 3636</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>19 Mar 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656485.html" title="view the scorecard for this row">ODI # 3641</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>19 Mar 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656485.html" title="view the scorecard for this row">ODI # 3641</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>7</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>26 Mar 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656493.html" title="view the scorecard for this row">ODI # 3645</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>26 Mar 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/656493.html" title="view the scorecard for this row">ODI # 3645</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>12</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>18 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/870731.html" title="view the scorecard for this row">ODI # 3658</a></td>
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
  <td nowrap="nowrap"><b>18 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/870731.html" title="view the scorecard for this row">ODI # 3658</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>21 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/870733.html" title="view the scorecard for this row">ODI # 3660</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>21 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/870733.html" title="view the scorecard for this row">ODI # 3660</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">25</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>24 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/870735.html" title="view the scorecard for this row">ODI # 3661</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>24 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/870735.html" title="view the scorecard for this row">ODI # 3661</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>0.2</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58204.html" class="data-link">Kanpur</a></td>
  <td nowrap="nowrap"><b>11 Oct 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/903593.html" title="view the scorecard for this row">ODI # 3689</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58204.html" class="data-link">Kanpur</a></td>
  <td nowrap="nowrap"><b>11 Oct 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/903593.html" title="view the scorecard for this row">ODI # 3689</a></td>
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
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>14 Oct 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/903595.html" title="view the scorecard for this row">ODI # 3692</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>14 Oct 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/903595.html" title="view the scorecard for this row">ODI # 3692</a></td>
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
  <td class="left"><a href="/ci/content/ground/377285.html" class="data-link">Rajkot</a></td>
  <td nowrap="nowrap"><b>18 Oct 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/903597.html" title="view the scorecard for this row">ODI # 3695</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">77</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/377285.html" class="data-link">Rajkot</a></td>
  <td nowrap="nowrap"><b>18 Oct 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/903597.html" title="view the scorecard for this row">ODI # 3695</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">138</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>22 Oct 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/903599.html" title="view the scorecard for this row">ODI # 3698</a></td>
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
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>22 Oct 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/903599.html" title="view the scorecard for this row">ODI # 3698</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>14</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>25 Oct 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/903601.html" title="view the scorecard for this row">ODI # 3700</a></td>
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
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>25 Oct 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/903601.html" title="view the scorecard for this row">ODI # 3700</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>12 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/895807.html" title="view the scorecard for this row">ODI # 3723</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>13</td>
  <td>0</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>12 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/895807.html" title="view the scorecard for this row">ODI # 3723</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">59</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/895809.html" title="view the scorecard for this row">ODI # 3724</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>7</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/895809.html" title="view the scorecard for this row">ODI # 3724</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>17 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/895811.html" title="view the scorecard for this row">ODI # 3725</a></td>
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
  <td nowrap="nowrap"><b>17 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/895811.html" title="view the scorecard for this row">ODI # 3725</a></td>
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
  <td class="left"><a href="/ci/content/ground/56370.html" class="data-link">Canberra</a></td>
  <td nowrap="nowrap"><b>20 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/895813.html" title="view the scorecard for this row">ODI # 3726</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">106</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56370.html" class="data-link">Canberra</a></td>
  <td nowrap="nowrap"><b>20 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/895813.html" title="view the scorecard for this row">ODI # 3726</a></td>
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
  <td nowrap="nowrap"><b>23 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/895815.html" title="view the scorecard for this row">ODI # 3727</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>23 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/895815.html" title="view the scorecard for this row">ODI # 3727</a></td>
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
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>16 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1030219.html" title="view the scorecard for this row">ODI # 3796</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>85*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>16 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1030219.html" title="view the scorecard for this row">ODI # 3796</a></td>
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
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>20 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1030221.html" title="view the scorecard for this row">ODI # 3797</a></td>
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
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>20 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1030221.html" title="view the scorecard for this row">ODI # 3797</a></td>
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
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>23 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1030223.html" title="view the scorecard for this row">ODI # 3798</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>154*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>23 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1030223.html" title="view the scorecard for this row">ODI # 3798</a></td>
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
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>26 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1030225.html" title="view the scorecard for this row">ODI # 3799</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>26 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1030225.html" title="view the scorecard for this row">ODI # 3799</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>29 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1030227.html" title="view the scorecard for this row">ODI # 3800</a></td>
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
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>29 Oct 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1030227.html" title="view the scorecard for this row">ODI # 3800</a></td>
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
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>15 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1034819.html" title="view the scorecard for this row">ODI # 3819</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>15 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1034819.html" title="view the scorecard for this row">ODI # 3819</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">8</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/58027.html" class="data-link">Cuttack</a></td>
  <td nowrap="nowrap"><b>19 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1034821.html" title="view the scorecard for this row">ODI # 3821</a></td>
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
  <td class="left"><a href="/ci/content/ground/58027.html" class="data-link">Cuttack</a></td>
  <td nowrap="nowrap"><b>19 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1034821.html" title="view the scorecard for this row">ODI # 3821</a></td>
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
  <td nowrap="nowrap"><b>22 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1034823.html" title="view the scorecard for this row">ODI # 3824</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>22 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1034823.html" title="view the scorecard for this row">ODI # 3824</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>81*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>4 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022353.html" title="view the scorecard for this row">ODI # 3878</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>4 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022353.html" title="view the scorecard for this row">ODI # 3878</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>8 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022361.html" title="view the scorecard for this row">ODI # 3882</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>17</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>8 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022361.html" title="view the scorecard for this row">ODI # 3882</a></td>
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
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>11 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022367.html" title="view the scorecard for this row">ODI # 3886</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>76*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>11 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022367.html" title="view the scorecard for this row">ODI # 3886</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>15 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022373.html" title="view the scorecard for this row">ODI # 3891</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>96*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>15 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022373.html" title="view the scorecard for this row">ODI # 3891</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>18 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022375.html" title="view the scorecard for this row">ODI # 3894</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>18 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1022375.html" title="view the scorecard for this row">ODI # 3894</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>23 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1098206.html" title="view the scorecard for this row">ODI # 3895</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>32*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>23 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1098206.html" title="view the scorecard for this row">ODI # 3895</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">87</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>25 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1098207.html" title="view the scorecard for this row">ODI # 3896</a></td>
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
  <td nowrap="nowrap"><b>25 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1098207.html" title="view the scorecard for this row">ODI # 3896</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208543.html" class="data-link">North Sound</a></td>
  <td nowrap="nowrap"><b>30 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1098208.html" title="view the scorecard for this row">ODI # 3898</a></td>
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
  <td class="left"><a href="/ci/content/ground/208543.html" class="data-link">North Sound</a></td>
  <td nowrap="nowrap"><b>30 Jun 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1098208.html" title="view the scorecard for this row">ODI # 3898</a></td>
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
  <td class="left"><a href="/ci/content/ground/208543.html" class="data-link">North Sound</a></td>
  <td nowrap="nowrap"><b>2 Jul 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1098209.html" title="view the scorecard for this row">ODI # 3900</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/208543.html" class="data-link">North Sound</a></td>
  <td nowrap="nowrap"><b>2 Jul 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1098209.html" title="view the scorecard for this row">ODI # 3900</a></td>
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
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>6 Jul 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1098210.html" title="view the scorecard for this row">ODI # 3902</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>111*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>6 Jul 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1098210.html" title="view the scorecard for this row">ODI # 3902</a></td>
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
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>20 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1109605.html" title="view the scorecard for this row">ODI # 3905</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>82*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59368.html" class="data-link">Dambulla</a></td>
  <td nowrap="nowrap"><b>20 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1109605.html" title="view the scorecard for this row">ODI # 3905</a></td>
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
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>24 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1109606.html" title="view the scorecard for this row">ODI # 3906</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>24 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1109606.html" title="view the scorecard for this row">ODI # 3906</a></td>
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
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>27 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1109607.html" title="view the scorecard for this row">ODI # 3907</a></td>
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
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>27 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1109607.html" title="view the scorecard for this row">ODI # 3907</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">131</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>31 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1109608.html" title="view the scorecard for this row">ODI # 3908</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>12</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>31 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1109608.html" title="view the scorecard for this row">ODI # 3908</a></td>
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
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>3 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1109609.html" title="view the scorecard for this row">ODI # 3909</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>3 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1109609.html" title="view the scorecard for this row">ODI # 3909</a></td>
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
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>17 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119496.html" title="view the scorecard for this row">ODI # 3910</a></td>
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
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>17 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119496.html" title="view the scorecard for this row">ODI # 3910</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>21 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119497.html" title="view the scorecard for this row">ODI # 3912</a></td>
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
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>21 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119497.html" title="view the scorecard for this row">ODI # 3912</a></td>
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
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>24 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119498.html" title="view the scorecard for this row">ODI # 3914</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>24 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119498.html" title="view the scorecard for this row">ODI # 3914</a></td>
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
  <td nowrap="nowrap"><b>28 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119499.html" title="view the scorecard for this row">ODI # 3917</a></td>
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
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>28 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119499.html" title="view the scorecard for this row">ODI # 3917</a></td>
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
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>1 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119500.html" title="view the scorecard for this row">ODI # 3919</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>1 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119500.html" title="view the scorecard for this row">ODI # 3919</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">121</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>22 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120090.html" title="view the scorecard for this row">ODI # 3928</a></td>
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
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>22 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120090.html" title="view the scorecard for this row">ODI # 3928</a></td>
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
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>25 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120091.html" title="view the scorecard for this row">ODI # 3931</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>25 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120091.html" title="view the scorecard for this row">ODI # 3931</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">113</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58204.html" class="data-link">Kanpur</a></td>
  <td nowrap="nowrap"><b>29 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120092.html" title="view the scorecard for this row">ODI # 3932</a></td>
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
  <td class="left"><a href="/ci/content/ground/58204.html" class="data-link">Kanpur</a></td>
  <td nowrap="nowrap"><b>29 Oct 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1120092.html" title="view the scorecard for this row">ODI # 3932</a></td>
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
  <td class="left"><a href="/ci/content/ground/59089.html" class="data-link">Durban</a></td>
  <td nowrap="nowrap"><b>1 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122279.html" title="view the scorecard for this row">ODI # 3969</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">112</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59089.html" class="data-link">Durban</a></td>
  <td nowrap="nowrap"><b>1 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122279.html" title="view the scorecard for this row">ODI # 3969</a></td>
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
  <td nowrap="nowrap"><b>4 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122280.html" title="view the scorecard for this row">ODI # 3970</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>46*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>4 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122280.html" title="view the scorecard for this row">ODI # 3970</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>160*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>7 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122281.html" title="view the scorecard for this row">ODI # 3971</a></td>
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
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>7 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122281.html" title="view the scorecard for this row">ODI # 3971</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>10 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122282.html" title="view the scorecard for this row">ODI # 3973</a></td>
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
  <td class="left"><a href="/ci/content/ground/59120.html" class="data-link">Johannesburg</a></td>
  <td nowrap="nowrap"><b>10 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122282.html" title="view the scorecard for this row">ODI # 3973</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>13 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122283.html" title="view the scorecard for this row">ODI # 3976</a></td>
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
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>13 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122283.html" title="view the scorecard for this row">ODI # 3976</a></td>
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
  <td nowrap="nowrap"><b>16 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122284.html" title="view the scorecard for this row">ODI # 3978</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>129*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>16 Feb 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1122284.html" title="view the scorecard for this row">ODI # 3978</a></td>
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
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>12 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119546.html" title="view the scorecard for this row">ODI # 4014</a></td>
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
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>12 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119546.html" title="view the scorecard for this row">ODI # 4014</a></td>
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
  <td nowrap="nowrap"><b>14 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119547.html" title="view the scorecard for this row">ODI # 4016</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>14 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119547.html" title="view the scorecard for this row">ODI # 4016</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>17 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119548.html" title="view the scorecard for this row">ODI # 4018</a></td>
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
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>17 Jul 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1119548.html" title="view the scorecard for this row">ODI # 4018</a></td>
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
  <td class="left"><a href="/ci/content/ground/680295.html" class="data-link">Guwahati</a></td>
  <td nowrap="nowrap"><b>21 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157754.html" title="view the scorecard for this row">ODI # 4056</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">140</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/680295.html" class="data-link">Guwahati</a></td>
  <td nowrap="nowrap"><b>21 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157754.html" title="view the scorecard for this row">ODI # 4056</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>157*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>24 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157755.html" title="view the scorecard for this row">ODI # 4059</a></td>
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
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>24 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157755.html" title="view the scorecard for this row">ODI # 4059</a></td>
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
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>27 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157756.html" title="view the scorecard for this row">ODI # 4062</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">107</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>27 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157756.html" title="view the scorecard for this row">ODI # 4062</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58317.html" class="data-link">Brabourne</a></td>
  <td nowrap="nowrap"><b>29 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157757.html" title="view the scorecard for this row">ODI # 4063</a></td>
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
  <td class="left"><a href="/ci/content/ground/58317.html" class="data-link">Brabourne</a></td>
  <td nowrap="nowrap"><b>29 Oct 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157757.html" title="view the scorecard for this row">ODI # 4063</a></td>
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
  <td class="left"><a href="/ci/content/ground/1120086.html" class="data-link">Thiruvananthapuram</a></td>
  <td nowrap="nowrap"><b>1 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157758.html" title="view the scorecard for this row">ODI # 4064</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>33*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/1120086.html" class="data-link">Thiruvananthapuram</a></td>
  <td nowrap="nowrap"><b>1 Nov 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1157758.html" title="view the scorecard for this row">ODI # 4064</a></td>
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
  <td nowrap="nowrap"><b>12 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144997.html" title="view the scorecard for this row">ODI # 4077</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>12 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144997.html" title="view the scorecard for this row">ODI # 4077</a></td>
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
  <td nowrap="nowrap"><b>15 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144998.html" title="view the scorecard for this row">ODI # 4078</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">104</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>15 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144998.html" title="view the scorecard for this row">ODI # 4078</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>18 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144999.html" title="view the scorecard for this row">ODI # 4079</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>18 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144999.html" title="view the scorecard for this row">ODI # 4079</a></td>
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
  <td class="left"><a href="/ci/content/ground/58857.html" class="data-link">Napier</a></td>
  <td nowrap="nowrap"><b>23 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153691.html" title="view the scorecard for this row">ODI # 4082</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58857.html" class="data-link">Napier</a></td>
  <td nowrap="nowrap"><b>23 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153691.html" title="view the scorecard for this row">ODI # 4082</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/444258.html" class="data-link">Mount Maunganui</a></td>
  <td nowrap="nowrap"><b>26 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153692.html" title="view the scorecard for this row">ODI # 4085</a></td>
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
  <td class="left"><a href="/ci/content/ground/444258.html" class="data-link">Mount Maunganui</a></td>
  <td nowrap="nowrap"><b>26 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153692.html" title="view the scorecard for this row">ODI # 4085</a></td>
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
  <td class="left"><a href="/ci/content/ground/444258.html" class="data-link">Mount Maunganui</a></td>
  <td nowrap="nowrap"><b>28 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153693.html" title="view the scorecard for this row">ODI # 4088</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">60</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/444258.html" class="data-link">Mount Maunganui</a></td>
  <td nowrap="nowrap"><b>28 Jan 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1153693.html" title="view the scorecard for this row">ODI # 4088</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58142.html" class="data-link">Hyderabad</a></td>
  <td nowrap="nowrap"><b>2 Mar 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1168242.html" title="view the scorecard for this row">ODI # 4102</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58142.html" class="data-link">Hyderabad</a></td>
  <td nowrap="nowrap"><b>2 Mar 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1168242.html" title="view the scorecard for this row">ODI # 4102</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">116</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>5 Mar 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1168243.html" title="view the scorecard for this row">ODI # 4106</a></td>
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
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>5 Mar 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1168243.html" title="view the scorecard for this row">ODI # 4106</a></td>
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
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>8 Mar 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1168244.html" title="view the scorecard for this row">ODI # 4109</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">123</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>8 Mar 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1168244.html" title="view the scorecard for this row">ODI # 4109</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>10 Mar 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1168245.html" title="view the scorecard for this row">ODI # 4111</a></td>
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
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>10 Mar 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1168245.html" title="view the scorecard for this row">ODI # 4111</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>13 Mar 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1168246.html" title="view the scorecard for this row">ODI # 4113</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">20</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>13 Mar 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1168246.html" title="view the scorecard for this row">ODI # 4113</a></td>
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
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>5 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144490.html" title="view the scorecard for this row">ODI # 4150</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>5 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144490.html" title="view the scorecard for this row">ODI # 4150</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">82</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>9 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144496.html" title="view the scorecard for this row">ODI # 4155</a></td>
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
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>9 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144496.html" title="view the scorecard for this row">ODI # 4155</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>16 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144504.html" title="view the scorecard for this row">ODI # 4161</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>16 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144504.html" title="view the scorecard for this row">ODI # 4161</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">67</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>22 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144510.html" title="view the scorecard for this row">ODI # 4169</a></td>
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
  <td class="left"><a href="/ci/content/ground/57312.html" class="data-link">Southampton</a></td>
  <td nowrap="nowrap"><b>22 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144510.html" title="view the scorecard for this row">ODI # 4169</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">72</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>27 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144516.html" title="view the scorecard for this row">ODI # 4175</a></td>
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
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>27 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144516.html" title="view the scorecard for this row">ODI # 4175</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>30 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144520.html" title="view the scorecard for this row">ODI # 4179</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>30 Jun 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144520.html" title="view the scorecard for this row">ODI # 4179</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">26</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>2 Jul 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144522.html" title="view the scorecard for this row">ODI # 4182</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>2 Jul 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144522.html" title="view the scorecard for this row">ODI # 4182</a></td>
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
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>6 Jul 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144526.html" title="view the scorecard for this row">ODI # 4187</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>34*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>6 Jul 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144526.html" title="view the scorecard for this row">ODI # 4187</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>9 Jul 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144528.html" title="view the scorecard for this row">ODI # 4190</a></td>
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
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>9 Jul 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1144528.html" title="view the scorecard for this row">ODI # 4190</a></td>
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
  <td nowrap="nowrap"><b>8 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1188624.html" title="view the scorecard for this row">ODI # 4196</a></td>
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
  <td nowrap="nowrap"><b>8 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1188624.html" title="view the scorecard for this row">ODI # 4196</a></td>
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
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>11 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1188625.html" title="view the scorecard for this row">ODI # 4197</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>11 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1188625.html" title="view the scorecard for this row">ODI # 4197</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>14 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1188626.html" title="view the scorecard for this row">ODI # 4199</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>114*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59475.html" class="data-link">Port of Spain</a></td>
  <td nowrap="nowrap"><b>14 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1188626.html" title="view the scorecard for this row">ODI # 4199</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>15 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187021.html" title="view the scorecard for this row">ODI # 4221</a></td>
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
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>15 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187021.html" title="view the scorecard for this row">ODI # 4221</a></td>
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
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>18 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187022.html" title="view the scorecard for this row">ODI # 4222</a></td>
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
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>18 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187022.html" title="view the scorecard for this row">ODI # 4222</a></td>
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
  <td class="left"><a href="/ci/content/ground/58027.html" class="data-link">Cuttack</a></td>
  <td nowrap="nowrap"><b>22 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187023.html" title="view the scorecard for this row">ODI # 4223</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">85</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/58027.html" class="data-link">Cuttack</a></td>
  <td nowrap="nowrap"><b>22 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187023.html" title="view the scorecard for this row">ODI # 4223</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>14 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187027.html" title="view the scorecard for this row">ODI # 4231</a></td>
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
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>14 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187027.html" title="view the scorecard for this row">ODI # 4231</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/377285.html" class="data-link">Rajkot</a></td>
  <td nowrap="nowrap"><b>17 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187028.html" title="view the scorecard for this row">ODI # 4232</a></td>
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
  <td class="left"><a href="/ci/content/ground/377285.html" class="data-link">Rajkot</a></td>
  <td nowrap="nowrap"><b>17 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187028.html" title="view the scorecard for this row">ODI # 4232</a></td>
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
  <td nowrap="nowrap"><b>19 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187029.html" title="view the scorecard for this row">ODI # 4233</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">89</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>19 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187029.html" title="view the scorecard for this row">ODI # 4233</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>5 Feb 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187682.html" title="view the scorecard for this row">ODI # 4235</a></td>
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
  <td class="left"><a href="/ci/content/ground/58831.html" class="data-link">Hamilton</a></td>
  <td nowrap="nowrap"><b>5 Feb 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187682.html" title="view the scorecard for this row">ODI # 4235</a></td>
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
  <td class="left"><a href="/ci/content/ground/58792.html" class="data-link">Auckland</a></td>
  <td nowrap="nowrap"><b>8 Feb 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187683.html" title="view the scorecard for this row">ODI # 4239</a></td>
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
  <td class="left"><a href="/ci/content/ground/58792.html" class="data-link">Auckland</a></td>
  <td nowrap="nowrap"><b>8 Feb 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187683.html" title="view the scorecard for this row">ODI # 4239</a></td>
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
  <td class="left"><a href="/ci/content/ground/444258.html" class="data-link">Mount Maunganui</a></td>
  <td nowrap="nowrap"><b>11 Feb 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187684.html" title="view the scorecard for this row">ODI # 4243</a></td>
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
  <td class="left"><a href="/ci/content/ground/444258.html" class="data-link">Mount Maunganui</a></td>
  <td nowrap="nowrap"><b>11 Feb 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1187684.html" title="view the scorecard for this row">ODI # 4243</a></td>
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
  <td nowrap="nowrap"><b>27 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223955.html" title="view the scorecard for this row">ODI # 4265</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>27 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223955.html" title="view the scorecard for this row">ODI # 4265</a></td>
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
  <td nowrap="nowrap"><b>29 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223956.html" title="view the scorecard for this row">ODI # 4266</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">89</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>29 Nov 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223956.html" title="view the scorecard for this row">ODI # 4266</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/56370.html" class="data-link">Canberra</a></td>
  <td nowrap="nowrap"><b>2 Dec 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223957.html" title="view the scorecard for this row">ODI # 4267</a></td>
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
  <td class="left"><a href="/ci/content/ground/56370.html" class="data-link">Canberra</a></td>
  <td nowrap="nowrap"><b>2 Dec 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223957.html" title="view the scorecard for this row">ODI # 4267</a></td>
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
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>23 Mar 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243393.html" title="view the scorecard for this row">ODI # 4281</a></td>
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
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>23 Mar 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243393.html" title="view the scorecard for this row">ODI # 4281</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>26 Mar 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243394.html" title="view the scorecard for this row">ODI # 4283</a></td>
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
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>26 Mar 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243394.html" title="view the scorecard for this row">ODI # 4283</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>28 Mar 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243395.html" title="view the scorecard for this row">ODI # 4284</a></td>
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
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>28 Mar 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1243395.html" title="view the scorecard for this row">ODI # 4284</a></td>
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
  <td class="left"><a href="/ci/content/ground/59147.html" class="data-link">Paarl</a></td>
  <td nowrap="nowrap"><b>19 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277082.html" title="view the scorecard for this row">ODI # 4344</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59147.html" class="data-link">Paarl</a></td>
  <td nowrap="nowrap"><b>19 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277082.html" title="view the scorecard for this row">ODI # 4344</a></td>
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
  <td class="left"><a href="/ci/content/ground/59147.html" class="data-link">Paarl</a></td>
  <td nowrap="nowrap"><b>21 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277083.html" title="view the scorecard for this row">ODI # 4346</a></td>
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
  <td class="left"><a href="/ci/content/ground/59147.html" class="data-link">Paarl</a></td>
  <td nowrap="nowrap"><b>21 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277083.html" title="view the scorecard for this row">ODI # 4346</a></td>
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
  <td nowrap="nowrap"><b>23 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277084.html" title="view the scorecard for this row">ODI # 4349</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>23 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1277084.html" title="view the scorecard for this row">ODI # 4349</a></td>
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
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>6 Feb 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1278676.html" title="view the scorecard for this row">ODI # 4353</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>6 Feb 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1278676.html" title="view the scorecard for this row">ODI # 4353</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>9 Feb 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1278677.html" title="view the scorecard for this row">ODI # 4355</a></td>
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
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>9 Feb 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1278677.html" title="view the scorecard for this row">ODI # 4355</a></td>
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
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>11 Feb 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1278678.html" title="view the scorecard for this row">ODI # 4356</a></td>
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
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>11 Feb 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1278678.html" title="view the scorecard for this row">ODI # 4356</a></td>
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
  <td nowrap="nowrap"><b>14 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1276908.html" title="view the scorecard for this row">ODI # 4428</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>14 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1276908.html" title="view the scorecard for this row">ODI # 4428</a></td>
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
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>17 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1276909.html" title="view the scorecard for this row">ODI # 4433</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>17 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1276909.html" title="view the scorecard for this row">ODI # 4433</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>4 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1340845.html" title="view the scorecard for this row">ODI # 4493</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>4 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1340845.html" title="view the scorecard for this row">ODI # 4493</a></td>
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
  <td nowrap="nowrap"><b>7 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1340846.html" title="view the scorecard for this row">ODI # 4496</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>7 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1340846.html" title="view the scorecard for this row">ODI # 4496</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">113</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56658.html" class="data-link">Chattogram</a></td>
  <td nowrap="nowrap"><b>10 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1340847.html" title="view the scorecard for this row">ODI # 4499</a></td>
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
  <td class="left"><a href="/ci/content/ground/56658.html" class="data-link">Chattogram</a></td>
  <td nowrap="nowrap"><b>10 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1340847.html" title="view the scorecard for this row">ODI # 4499</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">113</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/680295.html" class="data-link">Guwahati</a></td>
  <td nowrap="nowrap"><b>10 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348643.html" title="view the scorecard for this row">ODI # 4501</a></td>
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
  <td class="left"><a href="/ci/content/ground/680295.html" class="data-link">Guwahati</a></td>
  <td nowrap="nowrap"><b>10 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348643.html" title="view the scorecard for this row">ODI # 4501</a></td>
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
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>12 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348644.html" title="view the scorecard for this row">ODI # 4503</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>12 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348644.html" title="view the scorecard for this row">ODI # 4503</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>166*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/1120086.html" class="data-link">Thiruvananthapuram</a></td>
  <td nowrap="nowrap"><b>15 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348645.html" title="view the scorecard for this row">ODI # 4505</a></td>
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
  <td class="left"><a href="/ci/content/ground/1120086.html" class="data-link">Thiruvananthapuram</a></td>
  <td nowrap="nowrap"><b>15 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348645.html" title="view the scorecard for this row">ODI # 4505</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">8</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58142.html" class="data-link">Hyderabad</a></td>
  <td nowrap="nowrap"><b>18 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348646.html" title="view the scorecard for this row">ODI # 4507</a></td>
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
  <td class="left"><a href="/ci/content/ground/58142.html" class="data-link">Hyderabad</a></td>
  <td nowrap="nowrap"><b>18 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348646.html" title="view the scorecard for this row">ODI # 4507</a></td>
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
  <td class="left"><a href="/ci/content/ground/601879.html" class="data-link">Raipur</a></td>
  <td nowrap="nowrap"><b>21 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348647.html" title="view the scorecard for this row">ODI # 4509</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/601879.html" class="data-link">Raipur</a></td>
  <td nowrap="nowrap"><b>21 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348647.html" title="view the scorecard for this row">ODI # 4509</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>24 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348648.html" title="view the scorecard for this row">ODI # 4511</a></td>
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
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>24 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348648.html" title="view the scorecard for this row">ODI # 4511</a></td>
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
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>17 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348656.html" title="view the scorecard for this row">ODI # 4538</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>17 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348656.html" title="view the scorecard for this row">ODI # 4538</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>19 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348657.html" title="view the scorecard for this row">ODI # 4541</a></td>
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
  <td class="left"><a href="/ci/content/ground/58547.html" class="data-link">Visakhapatnam</a></td>
  <td nowrap="nowrap"><b>19 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348657.html" title="view the scorecard for this row">ODI # 4541</a></td>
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
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>22 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348658.html" title="view the scorecard for this row">ODI # 4545</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">54</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>22 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348658.html" title="view the scorecard for this row">ODI # 4545</a></td>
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
  <td class="left"><a href="/ci/content/ground/59429.html" class="data-link">Bridgetown</a></td>
  <td nowrap="nowrap"><b>27 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1381214.html" title="view the scorecard for this row">ODI # 4622</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59429.html" class="data-link">Bridgetown</a></td>
  <td nowrap="nowrap"><b>27 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1381214.html" title="view the scorecard for this row">ODI # 4622</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>2 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388394.html" title="view the scorecard for this row">ODI # 4630</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/33.html" class="data-link">Nepal</a></td>
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>4 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388398.html" title="view the scorecard for this row">ODI # 4632</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/33.html" class="data-link">Nepal</a></td>
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>4 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388398.html" title="view the scorecard for this row">ODI # 4632</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>122*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>10 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388406.html" title="view the scorecard for this row">ODI # 4639</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>10 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388406.html" title="view the scorecard for this row">ODI # 4639</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>12 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388407.html" title="view the scorecard for this row">ODI # 4641</a></td>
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
  <td nowrap="nowrap"><b>12 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388407.html" title="view the scorecard for this row">ODI # 4641</a></td>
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
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>17 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388414.html" title="view the scorecard for this row">ODI # 4649</a></td>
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
  <td class="left"><a href="/ci/content/ground/59306.html" class="data-link">Colombo (RPS)</a></td>
  <td nowrap="nowrap"><b>17 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1388414.html" title="view the scorecard for this row">ODI # 4649</a></td>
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
  <td class="left"><a href="/ci/content/ground/377285.html" class="data-link">Rajkot</a></td>
  <td nowrap="nowrap"><b>27 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1389390.html" title="view the scorecard for this row">ODI # 4657</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">56</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/377285.html" class="data-link">Rajkot</a></td>
  <td nowrap="nowrap"><b>27 Sep 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1389390.html" title="view the scorecard for this row">ODI # 4657</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>8 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384396.html" title="view the scorecard for this row">ODI # 4662</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">85</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/58008.html" class="data-link">Chennai</a></td>
  <td nowrap="nowrap"><b>8 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384396.html" title="view the scorecard for this row">ODI # 4662</a></td>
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
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>11 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384400.html" title="view the scorecard for this row">ODI # 4666</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/40.html" class="data-link">Afghanistan</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>11 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384400.html" title="view the scorecard for this row">ODI # 4666</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>14 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384403.html" title="view the scorecard for this row">ODI # 4669</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>14 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384403.html" title="view the scorecard for this row">ODI # 4669</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>0.3</td>
  <td>2</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>19 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384408.html" title="view the scorecard for this row">ODI # 4674</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>103*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>19 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384408.html" title="view the scorecard for this row">ODI # 4674</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>22 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384412.html" title="view the scorecard for this row">ODI # 4678</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">95</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>22 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384412.html" title="view the scorecard for this row">ODI # 4678</a></td>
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
  <td class="left"><a href="/ci/content/ground/1070094.html" class="data-link">Lucknow</a></td>
  <td nowrap="nowrap"><b>29 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384420.html" title="view the scorecard for this row">ODI # 4686</a></td>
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
  <td class="left"><a href="/ci/content/ground/1070094.html" class="data-link">Lucknow</a></td>
  <td nowrap="nowrap"><b>29 Oct 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384420.html" title="view the scorecard for this row">ODI # 4686</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">88</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>2 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384424.html" title="view the scorecard for this row">ODI # 4690</a></td>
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
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>2 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384424.html" title="view the scorecard for this row">ODI # 4690</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>5 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384428.html" title="view the scorecard for this row">ODI # 4694</a></td>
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
  <td class="left"><a href="/ci/content/ground/57980.html" class="data-link">Eden Gardens</a></td>
  <td nowrap="nowrap"><b>5 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384428.html" title="view the scorecard for this row">ODI # 4694</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>12 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384436.html" title="view the scorecard for this row">ODI # 4702</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>13</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/15.html" class="data-link">Netherlands</a></td>
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>12 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384436.html" title="view the scorecard for this row">ODI # 4702</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>15 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384437.html" title="view the scorecard for this row">ODI # 4703</a></td>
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
  <td class="left"><a href="/ci/content/ground/58324.html" class="data-link">Wankhede</a></td>
  <td nowrap="nowrap"><b>15 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384437.html" title="view the scorecard for this row">ODI # 4703</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/2.html" class="data-link">Australia</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>19 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384439.html" title="view the scorecard for this row">ODI # 4705</a></td>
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
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>19 Nov 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1384439.html" title="view the scorecard for this row">ODI # 4705</a></td>
 </tr>
</tbody>
</table>

<div id="engine-dd-type" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Change analysis type</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=batting;view=innings">Batting analysis</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=bowling;view=innings">Bowling analysis</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=fielding;view=innings">Fielding analysis</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-remove" class="engine-dd" style="z-index:99999;">
</div>
<div id="engine-dd-view" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Change allround view</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround">Career summary</a></li>
  <div class="engine-dd-sep"></div>
  <li><b>Innings by innings list</b></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=match">Match by match list</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=cumulative">Cumulative averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=reverse_cumulative">Reverse cumulative</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=series">Series averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=tour">Tour averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=ground">Ground averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=results">Match results</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=awards_match">Match awards</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=awards_series">Series awards</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-class" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Change type of match</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/253802.html?class=1;template=results;type=allround;view=innings">Test matches</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=innings">One-Day Internationals</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=3;template=results;type=allround;view=innings">Twenty20 Internationals</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=11;template=results;type=allround;view=innings">Combined Test, ODI and T20I records</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=20;template=results;type=allround;view=innings">Under-19s Youth Test matches</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=21;template=results;type=allround;view=innings">Under-19s Youth One-Day Internationals</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-menu" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Return to main menus</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/253802.html?class=2;type=allround;view=innings">Return to the query menu</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/253802.html?class=2;type=allround">Return to cleared query menu</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/stats">Statsguru main menu</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<table class="engineTable" style="margin:0px;">
 <tbody><tr class="data2">
  <td class="left">
   <b>Statsguru includes the following current or recent One-Day Internationals:</b>
  </td>
 </tr>
 <tr class="data2">
  <td class="left">
Zimbabwe v Ireland at Harare, 1st ODI, Dec 13, 2023
[<a href="/ci/engine/match/1408106.html">ODI # 4709</a>]<br>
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
          <td width="53" align="center"><a href="/ci/engine/player/253802.html?class=2;template=results;type=allround;view=innings;wrappertype=print" target="_top"><img src="https://i.imgci.com/espncricinfo/ciPhoto_print-bttn.jpg" alt="Print this page" width="53" height="20" border="0" align="absmiddle" title="Print this page"></a></td>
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

    if (tables.length >= 2) {
      final dataRows = tables[3].querySelectorAll('tr');

      for (var i = 1; i < dataRows.length; i++) {
        final columns = dataRows[i].querySelectorAll('td');
        if (columns.length >= 2) {
          final rowData = {
            'Inns': columns[0].text.trim(),
            'Runs': columns[1].text.trim(),
            'Opposition': columns[8].text.trim(),
            'Overs': columns[2].text.trim(),
            'Ground': columns[9].text.trim(),
            'Date': columns[10].text.trim(),
          };
          scoreData.add(rowData);
        }
      }
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
      appBar: AppBar(
    backgroundColor: Colors.blueGrey[800],
        title: Row(
          children: [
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
                      //  runsSorted = true;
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
                      // dateSorted = true;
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
                  child: Text('Virat Kohli:',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      color: Colors.white
                    ),),
                )
              ],
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(8,0,8,14),
              child: Text('Innings by innings list Odis:',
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
    );
  }
}