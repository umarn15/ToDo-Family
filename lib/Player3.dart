import 'package:flutter/material.dart';
import 'package:html/parser.dart' as htmlParser;
import 'package:html/dom.dart' as htmlDom;
import 'package:intl/intl.dart';

class player3 extends StatefulWidget {
  const player3({super.key});

  @override
  State<player3> createState() => _player3State();
}

class _player3State extends State<player3> {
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

  <li class="current">
   <a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=innings">Tests (2010 - 2023/24)</a>
  </li>
  <li class="">
   <a href="/ci/engine/player/267192.html?class=2;template=results;type=allround;view=innings">ODIs (2009/10 - 2023/24)</a>
  </li>
  <li class="">
   <a href="/ci/engine/player/267192.html?class=3;template=results;type=allround;view=innings">T20Is (2009/10 - 2023/24)</a>
  </li>
</ul>
    <select name="classselect" class="guruDropdown" size="1" onchange="javascript:location=this.form.classselect.options[this.form.classselect.selectedIndex].value;" style="vertical-align: middle">
     <option value="" selected="">- other -</option>
     <option value="/ci/engine/player/267192.html?class=11;template=results;type=allround;view=innings">All Test/ODI/T20I</option>
     <option value="/ci/engine/player/267192.html?class=21;template=results;type=allround;view=innings">Youth ODIs</option>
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
<a href="/ci/engine/player/267192.html?class=1;type=allround;view=innings"><img src="http://i.imgci.com/espncricinfo/dblBakArwB.gif" width="9" height="7" border="0" style="vertical-align: bottom; margin: 0px 7px 3px 0px;" alt="">Return to query menu</a><br><a href="/ci/engine/player/267192.html?class=1;type=allround"><img src="http://i.imgci.com/espncricinfo/dblBakArwW.gif" width="9" height="7" border="0" style="vertical-align: bottom; margin: 0px 7px 3px 0px;" alt="">Cleared query menu</a><br>  </td>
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
  <td class="left" nowrap="nowrap">2010-2023</td>
  <td>103</td>
  <td>9396</td>
  <td class="padAst">239</td>
  <td>58.36</td>
  <td>32</td>
  <td>19</td>
  <td>3/18</td>
  <td>53.05</td>
  <td>0</td>
  <td>168</td>
  <td>0</td>
  <td>5.30</td>
  <td style="white-space: nowrap;"><a href="/ci/content/player/267192.html" title="view the player profile">Profile</a></td>
 </tr>
</tbody>
</table>

<table class="engineTable">
<caption>Innings by innings list</caption>
<thead>
 <tr class="headlinks">
  <th nowrap=""><a href="/ci/engine/player/267192.html?class=1;orderby=innings_number;template=results;type=allround;view=innings" title="sort by innings number in match" class="black-link">Inns</a></th>
  <th class="padAst" nowrap=""><a href="/ci/engine/player/267192.html?class=1;orderby=batted_score;template=results;type=allround;view=innings" class="black-link" title="sort by runs scored">Score</a></th>
  <th title="overs bowled" nowrap="">Overs</th>
  <th nowrap=""><a href="/ci/engine/player/267192.html?class=1;orderby=conceded;template=results;type=allround;view=innings" class="black-link" title="sort by runs conceded">Conc</a></th>
  <th nowrap=""><a href="/ci/engine/player/267192.html?class=1;orderby=wickets;template=results;type=allround;view=innings" class="black-link" title="sort by wickets taken">Wkts</a></th>
  <th nowrap=""><a href="/ci/engine/player/267192.html?class=1;orderby=caught;template=results;type=allround;view=innings" title="sort by catches taken" class="black-link">Ct</a></th>
  <th nowrap=""><a href="/ci/engine/player/267192.html?class=1;orderby=stumped;template=results;type=allround;view=innings" class="black-link" title="sort by stumpings made">St</a></th>
  <th nowrap=""></th>
  <th title="opposition team name" class="left" nowrap="">Opposition</th>
  <th title="ground played on" class="left" nowrap="">Ground</th>
  <th nowrap=""><a href="/ci/engine/player/267192.html?class=1;orderby=start;orderbyad=reverse;template=results;type=allround;view=innings" class="black-link" title="sort by start date">Start Date<img src="http://i.imgci.com/espncricinfo/blackArrowUp.gif" width="10" height="10" border="0" alt="Ascending" style="vertical-align: middle;"></a></th>
  <th></th>
 </tr>
</thead>
<tbody>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">1</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>13 Jul 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/426394.html" title="view the scorecard for this row">Test # 1963</a></td>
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
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>13 Jul 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/426394.html" title="view the scorecard for this row">Test # 1963</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">12</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>13 Jul 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/426394.html" title="view the scorecard for this row">Test # 1963</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>21.0</td>
  <td>51</td>
  <td>3</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>13 Jul 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/426394.html" title="view the scorecard for this row">Test # 1963</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>21 Jul 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/426395.html" title="view the scorecard for this row">Test # 1965</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>7</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>21 Jul 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/426395.html" title="view the scorecard for this row">Test # 1965</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">77</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>21 Jul 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/426395.html" title="view the scorecard for this row">Test # 1965</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>9.0</td>
  <td>24</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>21 Jul 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/426395.html" title="view the scorecard for this row">Test # 1965</a></td>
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
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>16 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/428751.html" title="view the scorecard for this row">Test # 1984</a></td>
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
  <td nowrap="nowrap"><b>16 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/428751.html" title="view the scorecard for this row">Test # 1984</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">36</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>16 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/428751.html" title="view the scorecard for this row">Test # 1984</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>16 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/428751.html" title="view the scorecard for this row">Test # 1984</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/428752.html" title="view the scorecard for this row">Test # 1986</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>18.0</td>
  <td>71</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/428752.html" title="view the scorecard for this row">Test # 1986</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">38</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2010</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/428752.html" title="view the scorecard for this row">Test # 1986</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/428753.html" title="view the scorecard for this row">Test # 1989</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>13.0</td>
  <td>67</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/428753.html" title="view the scorecard for this row">Test # 1989</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>54*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2011</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/428753.html" title="view the scorecard for this row">Test # 1989</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>14 Mar 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/598814.html" title="view the scorecard for this row">Test # 2081</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>10.0</td>
  <td>63</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>14 Mar 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/598814.html" title="view the scorecard for this row">Test # 2081</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>14 Mar 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/598814.html" title="view the scorecard for this row">Test # 2081</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57991.html" class="data-link">Mohali</a></td>
  <td nowrap="nowrap"><b>14 Mar 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/598814.html" title="view the scorecard for this row">Test # 2081</a></td>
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
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>22 Mar 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/598815.html" title="view the scorecard for this row">Test # 2085</a></td>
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
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>22 Mar 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/598815.html" title="view the scorecard for this row">Test # 2085</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">18</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>22 Mar 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/598815.html" title="view the scorecard for this row">Test # 2085</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>22 Mar 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/598815.html" title="view the scorecard for this row">Test # 2085</a></td>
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
  <td nowrap="nowrap"><b>10 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566932.html" title="view the scorecard for this row">Test # 2090</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>10 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566932.html" title="view the scorecard for this row">Test # 2090</a></td>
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
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>10 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566932.html" title="view the scorecard for this row">Test # 2090</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">17</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>10 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566932.html" title="view the scorecard for this row">Test # 2090</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>6.0</td>
  <td>18</td>
  <td>3</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>18 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566933.html" title="view the scorecard for this row">Test # 2091</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>18 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566933.html" title="view the scorecard for this row">Test # 2091</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>14.0</td>
  <td>65</td>
  <td>1</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>18 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566933.html" title="view the scorecard for this row">Test # 2091</a></td>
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
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>18 Jul 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566933.html" title="view the scorecard for this row">Test # 2091</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">89</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>1 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566934.html" title="view the scorecard for this row">Test # 2092</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>6</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>1 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566934.html" title="view the scorecard for this row">Test # 2092</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">19</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>1 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566934.html" title="view the scorecard for this row">Test # 2092</a></td>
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
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>1 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566934.html" title="view the scorecard for this row">Test # 2092</a></td>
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
  <td class="left"><a href="/ci/content/ground/56901.html" class="data-link">Chester-le-Street</a></td>
  <td nowrap="nowrap"><b>9 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566935.html" title="view the scorecard for this row">Test # 2093</a></td>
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
  <td class="left"><a href="/ci/content/ground/56901.html" class="data-link">Chester-le-Street</a></td>
  <td nowrap="nowrap"><b>9 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566935.html" title="view the scorecard for this row">Test # 2093</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>1</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56901.html" class="data-link">Chester-le-Street</a></td>
  <td nowrap="nowrap"><b>9 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566935.html" title="view the scorecard for this row">Test # 2093</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">2</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56901.html" class="data-link">Chester-le-Street</a></td>
  <td nowrap="nowrap"><b>9 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566935.html" title="view the scorecard for this row">Test # 2093</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>138*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>21 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566936.html" title="view the scorecard for this row">Test # 2094</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>8.0</td>
  <td>16</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>21 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566936.html" title="view the scorecard for this row">Test # 2094</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">7</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>21 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566936.html" title="view the scorecard for this row">Test # 2094</a></td>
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
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>21 Aug 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/566936.html" title="view the scorecard for this row">Test # 2094</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592397.html" title="view the scorecard for this row">Test # 2103</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592397.html" title="view the scorecard for this row">Test # 2103</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592397.html" title="view the scorecard for this row">Test # 2103</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>4.0</td>
  <td>15</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Nov 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592397.html" title="view the scorecard for this row">Test # 2103</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>5 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592398.html" title="view the scorecard for this row">Test # 2105</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>5 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592398.html" title="view the scorecard for this row">Test # 2105</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>23*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>5 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592398.html" title="view the scorecard for this row">Test # 2105</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>7.0</td>
  <td>43</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>5 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592398.html" title="view the scorecard for this row">Test # 2105</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">111</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>13 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592399.html" title="view the scorecard for this row">Test # 2107</a></td>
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
  <td nowrap="nowrap"><b>13 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592399.html" title="view the scorecard for this row">Test # 2107</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">15</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>13 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592399.html" title="view the scorecard for this row">Test # 2107</a></td>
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
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>13 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592399.html" title="view the scorecard for this row">Test # 2107</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592400.html" title="view the scorecard for this row">Test # 2110</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592400.html" title="view the scorecard for this row">Test # 2110</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592400.html" title="view the scorecard for this row">Test # 2110</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2013</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592400.html" title="view the scorecard for this row">Test # 2110</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592401.html" title="view the scorecard for this row">Test # 2113</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592401.html" title="view the scorecard for this row">Test # 2113</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">7</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592401.html" title="view the scorecard for this row">Test # 2113</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/592401.html" title="view the scorecard for this row">Test # 2113</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">100</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>12 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648673.html" title="view the scorecard for this row">Test # 2119</a></td>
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
  <td nowrap="nowrap"><b>12 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648673.html" title="view the scorecard for this row">Test # 2119</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>12 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648673.html" title="view the scorecard for this row">Test # 2119</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59079.html" class="data-link">Centurion</a></td>
  <td nowrap="nowrap"><b>12 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648673.html" title="view the scorecard for this row">Test # 2119</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>8.0</td>
  <td>30</td>
  <td>1</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>20 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648675.html" title="view the scorecard for this row">Test # 2121</a></td>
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
  <td nowrap="nowrap"><b>20 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648675.html" title="view the scorecard for this row">Test # 2121</a></td>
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
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>20 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648675.html" title="view the scorecard for this row">Test # 2121</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>20 Feb 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648675.html" title="view the scorecard for this row">Test # 2121</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>1 Mar 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648677.html" title="view the scorecard for this row">Test # 2122</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>7</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>1 Mar 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648677.html" title="view the scorecard for this row">Test # 2122</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>36*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>1 Mar 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648677.html" title="view the scorecard for this row">Test # 2122</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>13.0</td>
  <td>43</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>1 Mar 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/648677.html" title="view the scorecard for this row">Test # 2122</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>6.0</td>
  <td>50</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>22 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/727927.html" title="view the scorecard for this row">Test # 2140</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>22 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/727927.html" title="view the scorecard for this row">Test # 2140</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>22 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/727927.html" title="view the scorecard for this row">Test # 2140</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/392627.html" class="data-link">Dubai (DSC)</a></td>
  <td nowrap="nowrap"><b>22 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/727927.html" title="view the scorecard for this row">Test # 2140</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>10.0</td>
  <td>41</td>
  <td>1</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>30 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/727929.html" title="view the scorecard for this row">Test # 2142</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>30 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/727929.html" title="view the scorecard for this row">Test # 2142</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>6.0</td>
  <td>54</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>30 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/727929.html" title="view the scorecard for this row">Test # 2142</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">97</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59396.html" class="data-link">Abu Dhabi</a></td>
  <td nowrap="nowrap"><b>30 Oct 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/727929.html" title="view the scorecard for this row">Test # 2142</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>162*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>9 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754737.html" title="view the scorecard for this row">Test # 2148</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>19</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>9 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754737.html" title="view the scorecard for this row">Test # 2148</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>52*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>9 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754737.html" title="view the scorecard for this row">Test # 2148</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>18</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>9 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754737.html" title="view the scorecard for this row">Test # 2148</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>17 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754739.html" title="view the scorecard for this row">Test # 2149</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">133</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>17 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754739.html" title="view the scorecard for this row">Test # 2149</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>17 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754739.html" title="view the scorecard for this row">Test # 2149</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">28</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>17 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754739.html" title="view the scorecard for this row">Test # 2149</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">192</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754741.html" title="view the scorecard for this row">Test # 2152</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>11</td>
  <td>0</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754741.html" title="view the scorecard for this row">Test # 2152</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754741.html" title="view the scorecard for this row">Test # 2152</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>10</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2014</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754741.html" title="view the scorecard for this row">Test # 2152</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>6 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754743.html" title="view the scorecard for this row">Test # 2156</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>4.0</td>
  <td>17</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>6 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754743.html" title="view the scorecard for this row">Test # 2156</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">71</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>6 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754743.html" title="view the scorecard for this row">Test # 2156</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>7</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>6 Jan 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/754743.html" title="view the scorecard for this row">Test # 2156</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>2</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59480.html" class="data-link">Roseau</a></td>
  <td nowrap="nowrap"><b>3 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/810423.html" title="view the scorecard for this row">Test # 2164</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59480.html" class="data-link">Roseau</a></td>
  <td nowrap="nowrap"><b>3 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/810423.html" title="view the scorecard for this row">Test # 2164</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>16</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59480.html" class="data-link">Roseau</a></td>
  <td nowrap="nowrap"><b>3 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/810423.html" title="view the scorecard for this row">Test # 2164</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td>5*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59480.html" class="data-link">Roseau</a></td>
  <td nowrap="nowrap"><b>3 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/810423.html" title="view the scorecard for this row">Test # 2164</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">199</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>11 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/810425.html" title="view the scorecard for this row">Test # 2166</a></td>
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
  <td nowrap="nowrap"><b>11 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/810425.html" title="view the scorecard for this row">Test # 2166</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>54*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>11 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/810425.html" title="view the scorecard for this row">Test # 2166</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/59458.html" class="data-link">Kingston</a></td>
  <td nowrap="nowrap"><b>11 Jun 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/810425.html" title="view the scorecard for this row">Test # 2166</a></td>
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
  <td nowrap="nowrap"><b>8 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743963.html" title="view the scorecard for this row">Test # 2170</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>8 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743963.html" title="view the scorecard for this row">Test # 2170</a></td>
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
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>8 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743963.html" title="view the scorecard for this row">Test # 2170</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">33</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56874.html" class="data-link">Cardiff</a></td>
  <td nowrap="nowrap"><b>8 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743963.html" title="view the scorecard for this row">Test # 2170</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">215</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>16 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743965.html" title="view the scorecard for this row">Test # 2171</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>9</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>16 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743965.html" title="view the scorecard for this row">Test # 2171</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">58</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>16 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743965.html" title="view the scorecard for this row">Test # 2171</a></td>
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
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>16 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743965.html" title="view the scorecard for this row">Test # 2171</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>29 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743967.html" title="view the scorecard for this row">Test # 2173</a></td>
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
  <td nowrap="nowrap"><b>29 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743967.html" title="view the scorecard for this row">Test # 2173</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>29 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743967.html" title="view the scorecard for this row">Test # 2173</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>29 Jul 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743967.html" title="view the scorecard for this row">Test # 2173</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>6 Aug 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743969.html" title="view the scorecard for this row">Test # 2175</a></td>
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
  <td nowrap="nowrap"><b>6 Aug 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743969.html" title="view the scorecard for this row">Test # 2175</a></td>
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
  <td class="left"><a href="/ci/content/ground/57219.html" class="data-link">Nottingham</a></td>
  <td nowrap="nowrap"><b>6 Aug 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743969.html" title="view the scorecard for this row">Test # 2175</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">143</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>20 Aug 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743971.html" title="view the scorecard for this row">Test # 2178</a></td>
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
  <td nowrap="nowrap"><b>20 Aug 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743971.html" title="view the scorecard for this row">Test # 2178</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>7</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>20 Aug 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/743971.html" title="view the scorecard for this row">Test # 2178</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>5 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892509.html" title="view the scorecard for this row">Test # 2185</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>5 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892509.html" title="view the scorecard for this row">Test # 2185</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">1</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>5 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892509.html" title="view the scorecard for this row">Test # 2185</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>5 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892509.html" title="view the scorecard for this row">Test # 2185</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>13 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892511.html" title="view the scorecard for this row">Test # 2187</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>4.0</td>
  <td>16</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>13 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892511.html" title="view the scorecard for this row">Test # 2187</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">138</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>13 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892511.html" title="view the scorecard for this row">Test # 2187</a></td>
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
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>13 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892511.html" title="view the scorecard for this row">Test # 2187</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>3</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>27 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892513.html" title="view the scorecard for this row">Test # 2190</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>27 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892513.html" title="view the scorecard for this row">Test # 2190</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>27 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892513.html" title="view the scorecard for this row">Test # 2190</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>27 Nov 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892513.html" title="view the scorecard for this row">Test # 2190</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>10 Dec 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892515.html" title="view the scorecard for this row">Test # 2193</a></td>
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
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>10 Dec 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892515.html" title="view the scorecard for this row">Test # 2193</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>10 Dec 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892515.html" title="view the scorecard for this row">Test # 2193</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>134*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892517.html" title="view the scorecard for this row">Test # 2195</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>21</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892517.html" title="view the scorecard for this row">Test # 2195</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>70*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892517.html" title="view the scorecard for this row">Test # 2195</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>5</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2015</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892517.html" title="view the scorecard for this row">Test # 2195</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892519.html" title="view the scorecard for this row">Test # 2198</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/892519.html" title="view the scorecard for this row">Test # 2198</a></td>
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
  <td nowrap="nowrap"><b>12 Feb 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/914237.html" title="view the scorecard for this row">Test # 2201</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">71</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58895.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>12 Feb 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/914237.html" title="view the scorecard for this row">Test # 2201</a></td>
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
  <td class="left"><a href="/ci/content/ground/58895.html" class="data-link">Wellington</a></td>
  <td nowrap="nowrap"><b>12 Feb 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/914237.html" title="view the scorecard for this row">Test # 2201</a></td>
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
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>20 Feb 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/914239.html" title="view the scorecard for this row">Test # 2202</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">138</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>20 Feb 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/914239.html" title="view the scorecard for this row">Test # 2202</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>20 Feb 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/914239.html" title="view the scorecard for this row">Test # 2202</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td>53*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/58810.html" class="data-link">Christchurch</a></td>
  <td nowrap="nowrap"><b>20 Feb 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/914239.html" title="view the scorecard for this row">Test # 2202</a></td>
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
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>26 Jul 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995451.html" title="view the scorecard for this row">Test # 2209</a></td>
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
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>26 Jul 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995451.html" title="view the scorecard for this row">Test # 2209</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>26 Jul 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995451.html" title="view the scorecard for this row">Test # 2209</a></td>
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
  <td class="left"><a href="/ci/content/ground/434211.html" class="data-link">Pallekele</a></td>
  <td nowrap="nowrap"><b>26 Jul 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995451.html" title="view the scorecard for this row">Test # 2209</a></td>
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
  <td nowrap="nowrap"><b>4 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995453.html" title="view the scorecard for this row">Test # 2213</a></td>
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
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>4 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995453.html" title="view the scorecard for this row">Test # 2213</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>4.0</td>
  <td>13</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>4 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995453.html" title="view the scorecard for this row">Test # 2213</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>4 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995453.html" title="view the scorecard for this row">Test # 2213</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>5</td>
  <td>0</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59308.html" class="data-link">Colombo (SSC)</a></td>
  <td nowrap="nowrap"><b>13 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995455.html" title="view the scorecard for this row">Test # 2217</a></td>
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
  <td class="left"><a href="/ci/content/ground/59308.html" class="data-link">Colombo (SSC)</a></td>
  <td nowrap="nowrap"><b>13 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995455.html" title="view the scorecard for this row">Test # 2217</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>13</td>
  <td>0</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59308.html" class="data-link">Colombo (SSC)</a></td>
  <td nowrap="nowrap"><b>13 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995455.html" title="view the scorecard for this row">Test # 2217</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">8</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59308.html" class="data-link">Colombo (SSC)</a></td>
  <td nowrap="nowrap"><b>13 Aug 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/995455.html" title="view the scorecard for this row">Test # 2217</a></td>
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
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>3 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000851.html" title="view the scorecard for this row">Test # 2230</a></td>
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
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>3 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000851.html" title="view the scorecard for this row">Test # 2230</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.1</td>
  <td>3</td>
  <td>1</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>3 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000851.html" title="view the scorecard for this row">Test # 2230</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">34</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>3 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000851.html" title="view the scorecard for this row">Test # 2230</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>48*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>12 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000853.html" title="view the scorecard for this row">Test # 2233</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>5</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>12 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000853.html" title="view the scorecard for this row">Test # 2233</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">31</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>12 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000853.html" title="view the scorecard for this row">Test # 2233</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>24 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000855.html" title="view the scorecard for this row">Test # 2236</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">59</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>24 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000855.html" title="view the scorecard for this row">Test # 2236</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>24 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000855.html" title="view the scorecard for this row">Test # 2236</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">40</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>24 Nov 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000855.html" title="view the scorecard for this row">Test # 2236</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">130</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000881.html" title="view the scorecard for this row">Test # 2240</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000881.html" title="view the scorecard for this row">Test # 2240</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">63</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000881.html" title="view the scorecard for this row">Test # 2240</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000881.html" title="view the scorecard for this row">Test # 2240</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>9</td>
  <td>0</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000883.html" title="view the scorecard for this row">Test # 2242</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>165*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000883.html" title="view the scorecard for this row">Test # 2242</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2016</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000883.html" title="view the scorecard for this row">Test # 2242</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000885.html" title="view the scorecard for this row">Test # 2245</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000885.html" title="view the scorecard for this row">Test # 2245</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">59</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000885.html" title="view the scorecard for this row">Test # 2245</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>5</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1000885.html" title="view the scorecard for this row">Test # 2245</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>23 Feb 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062573.html" title="view the scorecard for this row">Test # 2250</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>23 Feb 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062573.html" title="view the scorecard for this row">Test # 2250</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">109</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>23 Feb 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062573.html" title="view the scorecard for this row">Test # 2250</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/545380.html" class="data-link">Pune</a></td>
  <td nowrap="nowrap"><b>23 Feb 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062573.html" title="view the scorecard for this row">Test # 2250</a></td>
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
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>4 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062574.html" title="view the scorecard for this row">Test # 2251</a></td>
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
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>4 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062574.html" title="view the scorecard for this row">Test # 2251</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>4 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062574.html" title="view the scorecard for this row">Test # 2251</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">28</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57897.html" class="data-link">Bengaluru</a></td>
  <td nowrap="nowrap"><b>4 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062574.html" title="view the scorecard for this row">Test # 2251</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>178*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>16 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062575.html" title="view the scorecard for this row">Test # 2256</a></td>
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
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>16 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062575.html" title="view the scorecard for this row">Test # 2256</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/485865.html" class="data-link">Ranchi</a></td>
  <td nowrap="nowrap"><b>16 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062575.html" title="view the scorecard for this row">Test # 2256</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">111</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>25 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062576.html" title="view the scorecard for this row">Test # 2258</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>25 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062576.html" title="view the scorecard for this row">Test # 2258</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">17</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>25 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062576.html" title="view the scorecard for this row">Test # 2258</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/58056.html" class="data-link">Dharamsala</a></td>
  <td nowrap="nowrap"><b>25 Mar 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1062576.html" title="view the scorecard for this row">Test # 2258</a></td>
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
  <td nowrap="nowrap"><b>27 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1104284.html" title="view the scorecard for this row">Test # 2272</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>27 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1104284.html" title="view the scorecard for this row">Test # 2272</a></td>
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
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>27 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1104284.html" title="view the scorecard for this row">Test # 2272</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">37</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/236761.html" class="data-link">Mirpur</a></td>
  <td nowrap="nowrap"><b>27 Aug 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1104284.html" title="view the scorecard for this row">Test # 2272</a></td>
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
  <td class="left"><a href="/ci/content/ground/56658.html" class="data-link">Chattogram</a></td>
  <td nowrap="nowrap"><b>4 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1104285.html" title="view the scorecard for this row">Test # 2273</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">58</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56658.html" class="data-link">Chattogram</a></td>
  <td nowrap="nowrap"><b>4 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1104285.html" title="view the scorecard for this row">Test # 2273</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56658.html" class="data-link">Chattogram</a></td>
  <td nowrap="nowrap"><b>4 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1104285.html" title="view the scorecard for this row">Test # 2273</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/25.html" class="data-link">Bangladesh</a></td>
  <td class="left"><a href="/ci/content/ground/56658.html" class="data-link">Chattogram</a></td>
  <td nowrap="nowrap"><b>4 Sep 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1104285.html" title="view the scorecard for this row">Test # 2273</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>23 Nov 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072305.html" title="view the scorecard for this row">Test # 2282</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td>141*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>23 Nov 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072305.html" title="view the scorecard for this row">Test # 2282</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>8</td>
  <td>0</td>
  <td>4</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>23 Nov 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072305.html" title="view the scorecard for this row">Test # 2282</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>23 Nov 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072305.html" title="view the scorecard for this row">Test # 2282</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>2 Dec 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072306.html" title="view the scorecard for this row">Test # 2285</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>2 Dec 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072306.html" title="view the scorecard for this row">Test # 2285</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>2 Dec 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072306.html" title="view the scorecard for this row">Test # 2285</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>2 Dec 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072306.html" title="view the scorecard for this row">Test # 2285</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>3.0</td>
  <td>8</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>14 Dec 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072307.html" title="view the scorecard for this row">Test # 2288</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">239</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>14 Dec 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072307.html" title="view the scorecard for this row">Test # 2288</a></td>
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
  <td class="left"><a href="/ci/content/ground/56490.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>14 Dec 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072307.html" title="view the scorecard for this row">Test # 2288</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072308.html" title="view the scorecard for this row">Test # 2289</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072308.html" title="view the scorecard for this row">Test # 2289</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>102*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2017</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072308.html" title="view the scorecard for this row">Test # 2289</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>4 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072309.html" title="view the scorecard for this row">Test # 2291</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">83</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>4 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072309.html" title="view the scorecard for this row">Test # 2291</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>6</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>4 Jan 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1072309.html" title="view the scorecard for this row">Test # 2291</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59089.html" class="data-link">Durban</a></td>
  <td nowrap="nowrap"><b>1 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075982.html" title="view the scorecard for this row">Test # 2297</a></td>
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
  <td nowrap="nowrap"><b>1 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075982.html" title="view the scorecard for this row">Test # 2297</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">38</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59089.html" class="data-link">Durban</a></td>
  <td nowrap="nowrap"><b>1 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075982.html" title="view the scorecard for this row">Test # 2297</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>5.0</td>
  <td>3</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59089.html" class="data-link">Durban</a></td>
  <td nowrap="nowrap"><b>1 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075982.html" title="view the scorecard for this row">Test # 2297</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>9 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075983.html" title="view the scorecard for this row">Test # 2298</a></td>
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
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>9 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075983.html" title="view the scorecard for this row">Test # 2298</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">11</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>9 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075983.html" title="view the scorecard for this row">Test # 2298</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59159.html" class="data-link">Gqeberha</a></td>
  <td nowrap="nowrap"><b>9 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075983.html" title="view the scorecard for this row">Test # 2298</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>0</td>
  <td>0</td>
  <td>5</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>22 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075984.html" title="view the scorecard for this row">Test # 2300</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>22 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075984.html" title="view the scorecard for this row">Test # 2300</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>22 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075984.html" title="view the scorecard for this row">Test # 2300</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">7</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/59068.html" class="data-link">Cape Town</a></td>
  <td nowrap="nowrap"><b>22 Mar 2018</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1075984.html" title="view the scorecard for this row">Test # 2300</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">144</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>1 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152846.html" title="view the scorecard for this row">Test # 2353</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>9</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>1 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152846.html" title="view the scorecard for this row">Test # 2353</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">142</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>1 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152846.html" title="view the scorecard for this row">Test # 2353</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>0</td>
  <td>0</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>1 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152846.html" title="view the scorecard for this row">Test # 2353</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>6</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>14 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152847.html" title="view the scorecard for this row">Test # 2355</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">92</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>14 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152847.html" title="view the scorecard for this row">Test # 2355</a></td>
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
  <td nowrap="nowrap"><b>14 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152847.html" title="view the scorecard for this row">Test # 2355</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">sub</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>14 Aug 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152847.html" title="view the scorecard for this row">Test # 2355</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">211</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>4 Sep 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152849.html" title="view the scorecard for this row">Test # 2360</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>4 Sep 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152849.html" title="view the scorecard for this row">Test # 2360</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">82</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>4 Sep 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152849.html" title="view the scorecard for this row">Test # 2360</a></td>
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
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>4 Sep 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152849.html" title="view the scorecard for this row">Test # 2360</a></td>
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
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>12 Sep 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152850.html" title="view the scorecard for this row">Test # 2362</a></td>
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
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>12 Sep 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152850.html" title="view the scorecard for this row">Test # 2362</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>4</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>12 Sep 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152850.html" title="view the scorecard for this row">Test # 2362</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">23</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>12 Sep 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1152850.html" title="view the scorecard for this row">Test # 2362</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>6</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183530.html" title="view the scorecard for this row">Test # 2368</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183530.html" title="view the scorecard for this row">Test # 2368</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>21 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183530.html" title="view the scorecard for this row">Test # 2368</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>29 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183531.html" title="view the scorecard for this row">Test # 2372</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>6</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>29 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183531.html" title="view the scorecard for this row">Test # 2372</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>29 Nov 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183531.html" title="view the scorecard for this row">Test # 2372</a></td>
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
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>12 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183532.html" title="view the scorecard for this row">Test # 2374</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>12 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183532.html" title="view the scorecard for this row">Test # 2374</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">16</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>12 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183532.html" title="view the scorecard for this row">Test # 2374</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>12 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183532.html" title="view the scorecard for this row">Test # 2374</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183533.html" title="view the scorecard for this row">Test # 2376</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183533.html" title="view the scorecard for this row">Test # 2376</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">7</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183533.html" title="view the scorecard for this row">Test # 2376</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2019</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183533.html" title="view the scorecard for this row">Test # 2376</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183534.html" title="view the scorecard for this row">Test # 2378</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183534.html" title="view the scorecard for this row">Test # 2378</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/5.html" class="data-link">New Zealand</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183534.html" title="view the scorecard for this row">Test # 2378</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>3 Jan 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1183534.html" title="view the scorecard for this row">Test # 2378</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>17 Dec 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223869.html" title="view the scorecard for this row">Test # 2396</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>17 Dec 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223869.html" title="view the scorecard for this row">Test # 2396</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>17 Dec 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223869.html" title="view the scorecard for this row">Test # 2396</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td>1*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>17 Dec 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223869.html" title="view the scorecard for this row">Test # 2396</a></td>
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
  <td nowrap="nowrap"><b>26 Dec 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223870.html" title="view the scorecard for this row">Test # 2398</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223870.html" title="view the scorecard for this row">Test # 2398</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223870.html" title="view the scorecard for this row">Test # 2398</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2020</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223870.html" title="view the scorecard for this row">Test # 2398</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>7 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223871.html" title="view the scorecard for this row">Test # 2402</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>7 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223871.html" title="view the scorecard for this row">Test # 2402</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">81</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>7 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223871.html" title="view the scorecard for this row">Test # 2402</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>7 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223871.html" title="view the scorecard for this row">Test # 2402</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223872.html" title="view the scorecard for this row">Test # 2404</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223872.html" title="view the scorecard for this row">Test # 2404</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223872.html" title="view the scorecard for this row">Test # 2404</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>15 Jan 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1223872.html" title="view the scorecard for this row">Test # 2404</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>8 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263462.html" title="view the scorecard for this row">Test # 2440</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>8 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263462.html" title="view the scorecard for this row">Test # 2440</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>8 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263462.html" title="view the scorecard for this row">Test # 2440</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>8 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263462.html" title="view the scorecard for this row">Test # 2440</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">93</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>16 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263463.html" title="view the scorecard for this row">Test # 2441</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>16 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263463.html" title="view the scorecard for this row">Test # 2441</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>16 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263463.html" title="view the scorecard for this row">Test # 2441</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>0</td>
  <td>0</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>16 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263463.html" title="view the scorecard for this row">Test # 2441</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263464.html" title="view the scorecard for this row">Test # 2442</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263464.html" title="view the scorecard for this row">Test # 2442</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2021</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263464.html" title="view the scorecard for this row">Test # 2442</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>5 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263465.html" title="view the scorecard for this row">Test # 2446</a></td>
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
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>5 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263465.html" title="view the scorecard for this row">Test # 2446</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">23</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>5 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263465.html" title="view the scorecard for this row">Test # 2446</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>4.0</td>
  <td>10</td>
  <td>1</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>5 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263465.html" title="view the scorecard for this row">Test # 2446</a></td>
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
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>14 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263466.html" title="view the scorecard for this row">Test # 2449</a></td>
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
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>14 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263466.html" title="view the scorecard for this row">Test # 2449</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">27</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>14 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263466.html" title="view the scorecard for this row">Test # 2449</a></td>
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
  <td class="left"><a href="/ci/content/ground/56407.html" class="data-link">Hobart</a></td>
  <td nowrap="nowrap"><b>14 Jan 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1263466.html" title="view the scorecard for this row">Test # 2449</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>5</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>4 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288310.html" title="view the scorecard for this row">Test # 2453</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>4 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288310.html" title="view the scorecard for this row">Test # 2453</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.0</td>
  <td>15</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/59006.html" class="data-link">Rawalpindi</a></td>
  <td nowrap="nowrap"><b>4 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288310.html" title="view the scorecard for this row">Test # 2453</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>12 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288311.html" title="view the scorecard for this row">Test # 2455</a></td>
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
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>12 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288311.html" title="view the scorecard for this row">Test # 2455</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>12 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288311.html" title="view the scorecard for this row">Test # 2455</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/58956.html" class="data-link">Karachi</a></td>
  <td nowrap="nowrap"><b>12 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288311.html" title="view the scorecard for this row">Test # 2455</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>21 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288312.html" title="view the scorecard for this row">Test # 2458</a></td>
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
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>21 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288312.html" title="view the scorecard for this row">Test # 2458</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">17</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/58967.html" class="data-link">Lahore</a></td>
  <td nowrap="nowrap"><b>21 Mar 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1288312.html" title="view the scorecard for this row">Test # 2458</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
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
  <td nowrap="nowrap"><b>29 Jun 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1307301.html" title="view the scorecard for this row">Test # 2469</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>29 Jun 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1307301.html" title="view the scorecard for this row">Test # 2469</a></td>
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
  <td nowrap="nowrap"><b>29 Jun 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1307301.html" title="view the scorecard for this row">Test # 2469</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>29 Jun 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1307301.html" title="view the scorecard for this row">Test # 2469</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>145*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>8 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1307302.html" title="view the scorecard for this row">Test # 2471</a></td>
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
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>8 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1307302.html" title="view the scorecard for this row">Test # 2471</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/8.html" class="data-link">Sri Lanka</a></td>
  <td class="left"><a href="/ci/content/ground/59325.html" class="data-link">Galle</a></td>
  <td nowrap="nowrap"><b>8 Jul 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1307302.html" title="view the scorecard for this row">Test # 2471</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td>200*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>30 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317484.html" title="view the scorecard for this row">Test # 2477</a></td>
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
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>30 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317484.html" title="view the scorecard for this row">Test # 2477</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>20*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>30 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317484.html" title="view the scorecard for this row">Test # 2477</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>3</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>30 Nov 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317484.html" title="view the scorecard for this row">Test # 2477</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>8 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317485.html" title="view the scorecard for this row">Test # 2479</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>8 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317485.html" title="view the scorecard for this row">Test # 2479</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">35</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/4.html" class="data-link">West Indies</a></td>
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>8 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317485.html" title="view the scorecard for this row">Test # 2479</a></td>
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
  <td class="left"><a href="/ci/content/ground/56293.html" class="data-link">Adelaide</a></td>
  <td nowrap="nowrap"><b>8 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317485.html" title="view the scorecard for this row">Test # 2479</a></td>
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
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>17 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317492.html" title="view the scorecard for this row">Test # 2482</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>17 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317492.html" title="view the scorecard for this row">Test # 2482</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>17 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317492.html" title="view the scorecard for this row">Test # 2482</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">6</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56336.html" class="data-link">Brisbane</a></td>
  <td nowrap="nowrap"><b>17 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317492.html" title="view the scorecard for this row">Test # 2482</a></td>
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
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317493.html" title="view the scorecard for this row">Test # 2485</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317493.html" title="view the scorecard for this row">Test # 2485</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>2.5</td>
  <td>9</td>
  <td>1</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56441.html" class="data-link">Melbourne</a></td>
  <td nowrap="nowrap"><b>26 Dec 2022</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317493.html" title="view the scorecard for this row">Test # 2485</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">104</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>4 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317494.html" title="view the scorecard for this row">Test # 2488</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>0</td>
  <td>0</td>
  <td>1</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>4 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317494.html" title="view the scorecard for this row">Test # 2488</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>8</td>
  <td>0</td>
  <td>0</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/3.html" class="data-link">South Africa</a></td>
  <td class="left"><a href="/ci/content/ground/56544.html" class="data-link">Sydney</a></td>
  <td nowrap="nowrap"><b>4 Jan 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1317494.html" title="view the scorecard for this row">Test # 2488</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>9 Feb 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348652.html" title="view the scorecard for this row">Test # 2490</a></td>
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
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>9 Feb 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348652.html" title="view the scorecard for this row">Test # 2490</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>25*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/375326.html" class="data-link">Nagpur</a></td>
  <td nowrap="nowrap"><b>9 Feb 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348652.html" title="view the scorecard for this row">Test # 2490</a></td>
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
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>17 Feb 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348653.html" title="view the scorecard for this row">Test # 2493</a></td>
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
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>17 Feb 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348653.html" title="view the scorecard for this row">Test # 2493</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">9</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>17 Feb 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348653.html" title="view the scorecard for this row">Test # 2493</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/58040.html" class="data-link">Delhi</a></td>
  <td nowrap="nowrap"><b>17 Feb 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348653.html" title="view the scorecard for this row">Test # 2493</a></td>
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
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>1 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348654.html" title="view the scorecard for this row">Test # 2496</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>1 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348654.html" title="view the scorecard for this row">Test # 2496</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>1 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348654.html" title="view the scorecard for this row">Test # 2496</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/58150.html" class="data-link">Indore</a></td>
  <td nowrap="nowrap"><b>1 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348654.html" title="view the scorecard for this row">Test # 2496</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">38</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>9 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348655.html" title="view the scorecard for this row">Test # 2499</a></td>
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
  <td nowrap="nowrap"><b>9 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348655.html" title="view the scorecard for this row">Test # 2499</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td>10*</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57851.html" class="data-link">Ahmedabad</a></td>
  <td nowrap="nowrap"><b>9 Mar 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1348655.html" title="view the scorecard for this row">Test # 2499</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>7 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1358412.html" title="view the scorecard for this row">Test # 2505</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>7 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1358412.html" title="view the scorecard for this row">Test # 2505</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">34</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>7 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1358412.html" title="view the scorecard for this row">Test # 2505</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/6.html" class="data-link">India</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>7 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1358412.html" title="view the scorecard for this row">Test # 2505</a></td>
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
  <td nowrap="nowrap"><b>16 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336043.html" title="view the scorecard for this row">Test # 2507</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>16 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336043.html" title="view the scorecard for this row">Test # 2507</a></td>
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
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>16 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336043.html" title="view the scorecard for this row">Test # 2507</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">6</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/56788.html" class="data-link">Birmingham</a></td>
  <td nowrap="nowrap"><b>16 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336043.html" title="view the scorecard for this row">Test # 2507</a></td>
 </tr>
 <tr class="data1">
  <td>1</td>
  <td class="padAst">110</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>28 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336044.html" title="view the scorecard for this row">Test # 2508</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>1.0</td>
  <td>1</td>
  <td>0</td>
  <td>2</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>28 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336044.html" title="view the scorecard for this row">Test # 2508</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">34</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>28 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336044.html" title="view the scorecard for this row">Test # 2508</a></td>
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
  <td class="left"><a href="/ci/content/ground/57129.html" class="data-link">Lord's</a></td>
  <td nowrap="nowrap"><b>28 Jun 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336044.html" title="view the scorecard for this row">Test # 2508</a></td>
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
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>6 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336045.html" title="view the scorecard for this row">Test # 2509</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst" nowrap="nowrap">-</td>
  <td>DNB</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td>5</td>
  <td>0</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>6 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336045.html" title="view the scorecard for this row">Test # 2509</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">2</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>6 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336045.html" title="view the scorecard for this row">Test # 2509</a></td>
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
  <td class="left"><a href="/ci/content/ground/57092.html" class="data-link">Leeds</a></td>
  <td nowrap="nowrap"><b>6 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336045.html" title="view the scorecard for this row">Test # 2509</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>19 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336046.html" title="view the scorecard for this row">Test # 2512</a></td>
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
  <td nowrap="nowrap"><b>19 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336046.html" title="view the scorecard for this row">Test # 2512</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">17</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57160.html" class="data-link">Manchester</a></td>
  <td nowrap="nowrap"><b>19 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336046.html" title="view the scorecard for this row">Test # 2512</a></td>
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
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>27 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336047.html" title="view the scorecard for this row">Test # 2515</a></td>
 </tr>
 <tr class="data1">
  <td>2</td>
  <td class="padAst">71</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>27 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336047.html" title="view the scorecard for this row">Test # 2515</a></td>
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
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>27 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336047.html" title="view the scorecard for this row">Test # 2515</a></td>
 </tr>
 <tr class="data1">
  <td>4</td>
  <td class="padAst">54</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/1.html" class="data-link">England</a></td>
  <td class="left"><a href="/ci/content/ground/57127.html" class="data-link">The Oval</a></td>
  <td nowrap="nowrap"><b>27 Jul 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1336047.html" title="view the scorecard for this row">Test # 2515</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>14 Dec 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1375842.html" title="view the scorecard for this row">Test # 2518</a></td>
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
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>14 Dec 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1375842.html" title="view the scorecard for this row">Test # 2518</a></td>
 </tr>
 <tr class="data1">
  <td>3</td>
  <td class="padAst">45</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td nowrap="nowrap">-</td>
  <td></td>
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>14 Dec 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1375842.html" title="view the scorecard for this row">Test # 2518</a></td>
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
  <td class="left" nowrap="nowrap">v <a href="/ci/content/team/7.html" class="data-link">Pakistan</a></td>
  <td class="left"><a href="/ci/content/ground/1126475.html" class="data-link">Perth</a></td>
  <td nowrap="nowrap"><b>14 Dec 2023</b></td>
  <td style="white-space: nowrap;"><a href="/ci/engine/match/1375842.html" title="view the scorecard for this row">Test # 2518</a></td>
 </tr>
</tbody>
</table>

<div id="engine-dd-remove" class="engine-dd" style="z-index:99999;">
</div>
<div id="engine-dd-type" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Change analysis type</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=batting;view=innings">Batting analysis</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=bowling;view=innings">Bowling analysis</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=fielding;view=innings">Fielding analysis</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-menu" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Return to main menus</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/267192.html?class=1;type=allround;view=innings">Return to the query menu</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;type=allround">Return to cleared query menu</a></li>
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
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround">Career summary</a></li>
  <div class="engine-dd-sep"></div>
  <li><b>Innings by innings list</b></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=match">Match by match list</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=cumulative">Cumulative averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=reverse_cumulative">Reverse cumulative</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=series">Series averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=tour">Tour averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=ground">Ground averages</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=results">Match results</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=awards_match">Match awards</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=awards_series">Series awards</a></li>
  <div class="engine-dd-sep"></div>
 </ul>
</div>
<div id="engine-dd-class" class="engine-dd" style="z-index:99999;">
 <ul>
  <li><b>Change type of match</b></li>
  <div class="engine-dd-sep"></div>
  <li>&nbsp;</li>
  <li><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=innings">Test matches</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=2;template=results;type=allround;view=innings">One-Day Internationals</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=3;template=results;type=allround;view=innings">Twenty20 Internationals</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=11;template=results;type=allround;view=innings">Combined Test, ODI and T20I records</a></li>
  <div class="engine-dd-sep"></div>
  <li><a href="/ci/engine/player/267192.html?class=21;template=results;type=allround;view=innings">Under-19s Youth One-Day Internationals</a></li>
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
          <td width="53" align="center"><a href="/ci/engine/player/267192.html?class=1;template=results;type=allround;view=innings;wrappertype=print" target="_top"><img src="https://i.imgci.com/espncricinfo/ciPhoto_print-bttn.jpg" alt="Print this page" width="53" height="20" border="0" align="absmiddle" title="Print this page"></a></td>
        </tr>
      </tbody></table></td>
  </tr>
  <tr>
    <td colspan="2" height="10"></td>
  </tr>
</tbody></table>
 </div>
     ''' ;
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
                  child: Text('Steven Smith:',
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