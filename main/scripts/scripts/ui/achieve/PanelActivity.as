package ui.achieve
{
   import cfg.Global;
   import data.medal.MedalData;
   import data.medal.MedalDegreeData;
   import data.medal.MedalModel;
   import data.propData.NewPropDataList;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.achieve.Send;
   import ui.achieve.base.AchieveActPanel;
   import ui.achieve.base.AchieveActRender;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class PanelActivity extends F_displayPlugin
   {
      
      private var m_view:MovieClip;
      
      private var m_get0:F_button;
      
      private var m_get1:F_button;
      
      private var m_get2:F_button;
      
      private var m_get3:F_button;
      
      private var m_got0:MovieClip;
      
      private var m_got1:MovieClip;
      
      private var m_got2:MovieClip;
      
      private var m_got3:MovieClip;
      
      private var m_desc0:F_label;
      
      private var m_desc1:F_label;
      
      private var m_desc2:F_label;
      
      private var m_desc3:F_label;
      
      private var m_desc01:F_label;
      
      private var m_desc11:F_label;
      
      private var m_desc21:F_label;
      
      private var m_desc31:F_label;
      
      private var m_icon0:F_absGrid;
      
      private var m_icon1:F_absGrid;
      
      private var m_icon2:F_absGrid;
      
      private var m_icon3:F_absGrid;
      
      private var m_daily:F_label;
      
      private var m_weekly:F_label;
      
      private var m_dailyVal:int;
      
      private var m_weeklyVal:int;
      
      private var m_dailyB:F_button;
      
      private var m_weeklyB:F_button;
      
      private var m_currentTab:int;
      
      private var m_Lv0:F_label;
      
      private var m_Lv1:F_label;
      
      private var m_Lv2:F_label;
      
      private var m_Lv3:F_label;
      
      private var m_actPanel:AchieveActPanel;
      
      private var m_actPropList:Vector.<MedalDegreeData>;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      private var m_Lvs:Array;
      
      private var m_gets:Array;
      
      private var m_gots:Array;
      
      private var m_descs:Array;
      
      private var m_descs2:Array;
      
      private var m_dailyArr:Array;
      
      private var m_weeklyArr:Array;
      
      private var m_icons:Array;
      
      private var m_name0:String = "fla_btnGet0";
      
      private var m_name1:String = "fla_btnGet1";
      
      private var m_name2:String = "fla_btnGet2";
      
      private var m_name3:String = "fla_btnGet3";
      
      public function PanelActivity(param1:MovieClip)
      {
         super(param1);
         m_view = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_get0 = new F_button(m_view["fla_btnGet0"]);
         m_get1 = new F_button(m_view["fla_btnGet1"]);
         m_get2 = new F_button(m_view["fla_btnGet2"]);
         m_get3 = new F_button(m_view["fla_btnGet3"]);
         m_get0.name = m_name0;
         m_get1.name = m_name1;
         m_get2.name = m_name2;
         m_get3.name = m_name3;
         m_got0 = m_view["fla_mcGot0"] as MovieClip;
         m_got1 = m_view["fla_mcGot1"] as MovieClip;
         m_got2 = m_view["fla_mcGot2"] as MovieClip;
         m_got3 = m_view["fla_mcGot3"] as MovieClip;
         m_desc0 = new F_label(m_view["fla_textDesc0"]);
         m_desc1 = new F_label(m_view["fla_textDesc1"]);
         m_desc2 = new F_label(m_view["fla_textDesc2"]);
         m_desc3 = new F_label(m_view["fla_textDesc3"]);
         m_desc01 = new F_label(m_view["fla_textDesc01"]);
         m_desc11 = new F_label(m_view["fla_textDesc11"]);
         m_desc21 = new F_label(m_view["fla_textDesc21"]);
         m_desc31 = new F_label(m_view["fla_textDesc31"]);
         m_icon0 = new F_absGrid(1,m_view["fla_mcIcon0"]);
         m_icon1 = new F_absGrid(2,m_view["fla_mcIcon1"]);
         m_icon2 = new F_absGrid(3,m_view["fla_mcIcon2"]);
         m_icon3 = new F_absGrid(4,m_view["fla_mcIcon3"]);
         m_daily = new F_label(m_view["fla_textActDaily"]);
         m_weekly = new F_label(m_view["fla_textActWeekly"]);
         m_Lv0 = new F_label(m_view["fla_textLv0"]);
         m_Lv1 = new F_label(m_view["fla_textLv1"]);
         m_Lv2 = new F_label(m_view["fla_textLv2"]);
         m_Lv3 = new F_label(m_view["fla_textLv3"]);
         m_dailyB = new F_button(m_view["fla_btnDay"]);
         m_weeklyB = new F_button(m_view["fla_btnWeek"]);
         m_Lvs = [];
         m_gets = [];
         m_gots = [];
         m_icons = [];
         m_descs = [];
         m_descs2 = [];
         m_Lvs.push(m_Lv0,m_Lv1,m_Lv2,m_Lv3);
         m_gets.push(m_get0,m_get1,m_get2,m_get3);
         m_gots.push(m_got0,m_got1,m_got2,m_got3);
         m_icons.push(m_icon0,m_icon1,m_icon2,m_icon3);
         m_descs.push(m_desc0,m_desc1,m_desc2,m_desc3);
         m_descs2.push(m_desc01,m_desc11,m_desc21,m_desc31);
         m_actPanel = new AchieveActPanel(m_view["fla_mcOutputLayer"],m_view["fla_mcScroll"]);
         m_actPanel.visible = true;
         m_actPanel.itemRenderer = new AchieveActRender();
         m_actPanel.addEventListener("itemClick",onActRenderClickHandler);
         this.m_currentTab = 1;
         initListerner();
         m_weeklyB.selected = false;
         m_dailyB.selected = true;
      }
      
      public function resetType(param1:int) : void
      {
         m_currentTab = param1;
         switch(m_currentTab - 1)
         {
            case 0:
               m_weeklyB.selected = false;
               m_dailyB.selected = true;
               break;
            case 1:
               m_weeklyB.selected = true;
               m_dailyB.selected = false;
         }
      }
      
      private function initListerner() : void
      {
         Global.g_LocalEvents.addEventListener("ACHIEVE_GET_REMAIN_ACT",updateActList);
         m_get0.addDisObjectEventListener("click",onGetHandler);
         m_get1.addDisObjectEventListener("click",onGetHandler);
         m_get2.addDisObjectEventListener("click",onGetHandler);
         m_get3.addDisObjectEventListener("click",onGetHandler);
         m_dailyB.addDisObjectEventListener("click",onDaily);
         m_weeklyB.addDisObjectEventListener("click",onWeekly);
      }
      
      private function removeListerner() : void
      {
         Global.g_LocalEvents.removeEventListener("ACHIEVE_GET_REMAIN_ACT",updateActList);
         m_get0.removeDisObjectEventListener("click",onGetHandler);
         m_get1.removeDisObjectEventListener("click",onGetHandler);
         m_get2.removeDisObjectEventListener("click",onGetHandler);
         m_get3.removeDisObjectEventListener("click",onGetHandler);
         m_dailyB.removeDisObjectEventListener("click",onDaily);
         m_weeklyB.removeDisObjectEventListener("click",onWeekly);
      }
      
      private function onGetHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:SimpleButton = param1.target as SimpleButton;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(m_gets[_loc2_].name == _loc5_.name)
            {
               break;
            }
            _loc2_++;
         }
         if(this.m_currentTab == 1)
         {
            _loc3_ = 0;
            while(_loc3_ < this.m_dailyArr.length)
            {
               if(m_dailyArr[_loc3_][0] == int(m_Lvs[_loc2_].text))
               {
                  break;
               }
               _loc3_++;
            }
            Send.getActAward(m_dailyArr[_loc3_][3],this.m_currentTab);
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < this.m_weeklyArr.length)
            {
               if(m_weeklyArr[_loc3_][0] == int(m_Lvs[_loc2_].text))
               {
                  break;
               }
               _loc3_++;
            }
            Send.getActAward(m_weeklyArr[_loc3_][3],this.m_currentTab);
         }
      }
      
      private function onDaily(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:PropBaseData = null;
         this.m_currentTab = 1;
         m_weeklyB.selected = false;
         m_dailyB.selected = true;
         showIcon();
         _loc2_ = int(m_dailyArr.length > 4 ? 4 : m_dailyArr.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            m_Lvs[_loc3_].text = m_dailyArr[_loc3_][0].toString();
            if(m_dailyArr[_loc3_][1] == 1)
            {
               m_gets[_loc3_].visible = false;
               m_gots[_loc3_].visible = true;
            }
            else if(m_dailyArr[_loc3_][0] > this.m_dailyVal)
            {
               m_gets[_loc3_].visible = true;
               m_gots[_loc3_].visible = false;
               m_gets[_loc3_].enabled = false;
               m_gets[_loc3_].button.enabled = false;
            }
            else
            {
               m_gets[_loc3_].visible = true;
               m_gots[_loc3_].visible = false;
               m_gets[_loc3_].enabled = true;
               m_gets[_loc3_].button.enabled = true;
            }
            _loc4_ = NewPropDataList.g_propList.getProp(m_dailyArr[_loc3_][2]);
            m_icons[_loc3_].addOrUpdateIcon(_loc4_);
            _loc3_++;
         }
         hideIcon(_loc3_);
      }
      
      private function onWeekly(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:PropBaseData = null;
         this.m_currentTab = 2;
         m_weeklyB.selected = true;
         m_dailyB.selected = false;
         showIcon();
         _loc2_ = int(m_weeklyArr.length > 4 ? 4 : m_weeklyArr.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            m_Lvs[_loc3_].text = m_weeklyArr[_loc3_][0].toString();
            if(m_weeklyArr[_loc3_][1] == 1)
            {
               m_gets[_loc3_].visible = false;
               m_gots[_loc3_].visible = true;
            }
            else if(m_weeklyArr[_loc3_][0] > this.m_weeklyVal)
            {
               m_gets[_loc3_].visible = true;
               m_gots[_loc3_].visible = false;
               m_gets[_loc3_].enabled = false;
               m_gets[_loc3_].button.enabled = false;
            }
            else
            {
               m_gets[_loc3_].visible = true;
               m_gots[_loc3_].visible = false;
               m_gets[_loc3_].enabled = true;
               m_gets[_loc3_].button.enabled = true;
            }
            _loc4_ = NewPropDataList.g_propList.getProp(m_weeklyArr[_loc3_][2]);
            m_icons[_loc3_].addOrUpdateIcon(_loc4_);
            _loc3_++;
         }
         hideIcon(_loc3_);
      }
      
      private function initPass() : void
      {
      }
      
      private function sortActFunction(param1:MedalDegreeData, param2:MedalDegreeData) : int
      {
         if(param1.fin < param2.fin)
         {
            return 1;
         }
         if(param1.fin > param2.fin)
         {
            return -1;
         }
         return 0;
      }
      
      public function updateActList(param1:LocalEvent) : void
      {
         var _loc3_:int = 0;
         showIcon();
         m_actPropList = MedalModel.getInstance().AchieveSortList;
         if(!m_actPropList)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < m_actPropList.length)
         {
            m_actPropList[_loc3_].isSelected = false;
            _loc3_++;
         }
         m_dataProvider = new ArrayCollection();
         _loc3_ = 0;
         while(_loc3_ < m_actPropList.length)
         {
            m_dataProvider.addItem(m_actPropList[_loc3_]);
            _loc3_++;
         }
         m_actPanel.dataProvider = m_dataProvider;
         m_isDataChanged = true;
         var _loc2_:int = int(MedalModel.getInstance().daily);
         this.m_dailyVal = _loc2_;
         this.m_daily.text = _loc2_.toString();
         var _loc6_:int = int(MedalModel.getInstance().weekly);
         this.m_weeklyVal = _loc6_;
         this.m_weekly.text = _loc6_.toString();
         var _loc5_:Array;
         m_dailyArr = _loc5_ = MedalModel.getInstance().list1;
         var _loc4_:Array;
         m_weeklyArr = _loc4_ = MedalModel.getInstance().list2;
         if(this.m_currentTab == 1)
         {
            this.onDaily(null);
         }
         else
         {
            this.onWeekly(null);
         }
      }
      
      private function sortFunction(param1:MedalData, param2:MedalData) : int
      {
         if(param1.type < param2.type)
         {
            return -1;
         }
         if(param1.type > param2.type)
         {
            return 1;
         }
         return 0;
      }
      
      private function onActRenderClickHandler(param1:ItemClickEvent) : void
      {
         var _loc3_:* = null;
         var _loc2_:int = 0;
         m_dataProvider = new ArrayCollection();
         _loc2_ = 0;
         while(_loc2_ < m_actPropList.length)
         {
            if(_loc2_ == param1.index - 1)
            {
               m_actPropList[_loc2_].isSelected = true;
            }
            else
            {
               m_actPropList[_loc2_].isSelected = false;
            }
            m_dataProvider.addItem(m_actPropList[_loc2_]);
            _loc2_++;
         }
         m_actPanel.dataProvider = m_dataProvider;
         m_isDataChanged = true;
      }
      
      private function hideIcon(param1:int) : void
      {
         var _loc2_:int = 0;
         if(param1 >= 4)
         {
            return;
         }
         _loc2_ = param1;
         while(_loc2_ < 4)
         {
            m_Lvs[_loc2_].visible = false;
            m_gets[_loc2_].visible = false;
            m_gots[_loc2_].visible = false;
            m_icons[_loc2_].visible = false;
            m_descs[_loc2_].visible = false;
            m_descs2[_loc2_].visible = false;
            _loc2_++;
         }
      }
      
      private function showIcon() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_Lvs[_loc1_].visible = true;
            m_gets[_loc1_].visible = true;
            m_gots[_loc1_].visible = true;
            m_icons[_loc1_].visible = true;
            m_descs[_loc1_].visible = true;
            m_descs2[_loc1_].visible = true;
            _loc1_++;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
      }
   }
}

