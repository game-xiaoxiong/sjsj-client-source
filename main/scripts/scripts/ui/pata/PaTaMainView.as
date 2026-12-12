package ui.pata
{
   import cfg.Global;
   import control.mouse.icon.AbsIcon;
   import data.GameData;
   import data.passData.PassData;
   import data.pata.PA_TA_STATE;
   import data.pata.PaTaData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import net.protocol.pass.Send;
   import ui.loading.FightLoadingControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class PaTaMainView extends UIComponent
   {
      
      private static var ms_rewardItemMap:Array = [];
      
      public var m_main:Sprite;
      
      private var m_icon:AbsIcon;
      
      private var m_itemList:Vector.<F_absGrid>;
      
      private var m_selectFloor:int;
      
      private var POS_MAP:Array = [];
      
      private var m_floorList:Vector.<SimpleButton>;
      
      private var m_propList:Array = [12029,12030,12031,12032,12033];
      
      private var m_heroBoard:F_button;
      
      public function PaTaMainView()
      {
         var _loc5_:XML = null;
         var _loc1_:String = null;
         var _loc2_:Array = null;
         var _loc6_:Array = null;
         var _loc4_:PropFitData = null;
         var _loc7_:F_absGrid = null;
         var _loc8_:PropBaseData = null;
         super();
         this.hasMask = true;
         isExclusive = true;
         exclusiveType = 1;
         m_main = Global.g_ResourcesManager.getResForDisObj("NSJ_Pata_Main_Spr") as Sprite;
         addChild(m_main);
         m_main["f_btnStart"].addEventListener("click",onStart);
         m_main["f_btnClose"].addEventListener("click",onClose);
         m_main["f_txtSelectFloor"].text = "5层奖励";
         var _loc3_:int = 0;
         if(ms_rewardItemMap.length == 0)
         {
            _loc5_ = Global.g_ResourcesManager.getResXML("propTowerDrop");
            _loc1_ = String(_loc5_.item[0].@ItemList);
            _loc2_ = _loc1_.split(";");
            _loc6_ = [];
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc6_ = _loc2_[_loc3_].split(",");
               _loc4_ = GameData.g_propList.getProp(_loc6_[1]) as PropFitData;
               _loc4_.curHeapNum = _loc6_[2];
               ms_rewardItemMap.push(_loc4_);
               _loc3_++;
            }
         }
         m_floorList = new Vector.<SimpleButton>();
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            m_floorList.push(m_main["f_floor" + _loc3_]);
            SimpleButton(m_main["f_floor" + _loc3_]).addEventListener("click",onChangeBtn);
            POS_MAP.push({
               "x":m_floorList[_loc3_].x + 22,
               "y":m_floorList[_loc3_].y - 45
            });
            _loc3_++;
         }
         m_itemList = new Vector.<F_absGrid>();
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            _loc7_ = new F_absGrid(0,m_main["fla_mcItemSlot" + _loc3_]);
            _loc8_ = GameData.g_propList.getProp(m_propList[_loc3_ - 1]);
            _loc7_.addOrUpdateIcon(_loc8_);
            m_itemList.push(_loc7_);
            _loc3_++;
         }
         m_heroBoard = new F_button(m_main["fla_btnHeroBoard"]);
         m_heroBoard.addEventListener("click",onHeroBoardClick);
      }
      
      private function onHeroBoardClick(param1:MouseEvent) : void
      {
         PaTaControl.getInstance().showHeroBoard();
      }
      
      private function onChangeBtn(param1:MouseEvent) : void
      {
         if(GameData.me.vipStatus != 1)
         {
            if(param1.target == m_main["f_floor0"])
            {
               m_main["f_btnStart"].filters = [];
               m_main["f_btnStart"].mouseEnabled = true;
            }
            else
            {
               m_main["f_btnStart"].filters = ColorTool.FILTER_GREY_COLOR;
               m_main["f_btnStart"].mouseEnabled = false;
            }
         }
         else
         {
            m_main["f_btnStart"].filters = [];
            m_main["f_btnStart"].mouseEnabled = true;
         }
         var _loc2_:int = int(String(param1.target.name).substring(7));
         m_main["f_txtSelectFloor"].text = (_loc2_ + 1) * 5 + "层奖励";
         m_main["f_head"].x = POS_MAP[_loc2_]["x"];
         m_main["f_head"].y = POS_MAP[_loc2_]["y"];
         m_selectFloor = _loc2_;
      }
      
      override public function show() : void
      {
         super.show();
         setActualSize(1000,560);
         SimpleButton(m_main["f_floor0"]).dispatchEvent(new MouseEvent("click"));
      }
      
      public function updatePower() : void
      {
         var _loc2_:String = null;
         var _loc1_:PA_TA_STATE = PaTaData.dataList[0];
         if(_loc1_.powerfulLevelTime >= 60)
         {
            _loc2_ = int(_loc1_.powerfulLevelTime / 60) + "分" + _loc1_.powerfulLevelTime % 60 + "秒";
         }
         else
         {
            _loc2_ = _loc1_.powerfulLevelTime % 60 + "秒";
         }
         m_main["f_txtBaZhu"].text = _loc1_.powerfulLevel + "层(" + _loc2_ + ")";
      }
      
      public function refreshData() : void
      {
         var _loc5_:String = null;
         var _loc4_:int = 0;
         var _loc1_:PA_TA_STATE = PaTaData.dataList[0];
         if(_loc1_.maxLevel == 0)
         {
            m_main["f_txtTheTop"].text = "无";
            m_main["f_txtBaZhu"].text = "无";
            setGray(1);
         }
         else
         {
            if(_loc1_.maxLevelTime >= 60)
            {
               _loc5_ = int(_loc1_.maxLevelTime / 60) + "分" + _loc1_.maxLevelTime % 60 + "秒";
            }
            else
            {
               _loc5_ = _loc1_.maxLevelTime % 60 + "秒";
            }
            m_main["f_txtTheTop"].text = _loc1_.maxLevel + "层(" + _loc5_ + ")";
            setGray(_loc1_.maxLevel);
            if(_loc1_.powerfulLevelTime >= 60)
            {
               _loc5_ = int(_loc1_.powerfulLevelTime / 60) + "分" + _loc1_.powerfulLevelTime % 60 + "秒";
            }
            else
            {
               _loc5_ = _loc1_.powerfulLevelTime % 60 + "秒";
            }
            m_main["f_txtBaZhu"].text = _loc1_.powerfulLevel + "层(" + _loc5_ + ")";
         }
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(_loc1_.passId));
         var _loc3_:PassData = GameData.g_passKeyBox.getValue(_loc1_.passId);
         _loc4_ = _loc3_.cycleCount - _loc2_;
         m_main["f_todayTime"].text = String(_loc4_) + "/" + _loc3_.cycleCount;
      }
      
      public function onStart(param1:MouseEvent) : void
      {
         this.hide();
         FightLoadingControl.getInstance().type = 1;
         FightLoadingControl.getInstance().start(onLoadingFightResCompleted);
      }
      
      private function onLoadingFightResCompleted() : void
      {
         PaTaData.totalTime = 0;
         PaTaData.rewardItemID = 0;
         PaTaData.finishFloor = 0;
         PaTaData.startFloor = m_selectFloor * 5 + 1;
         PaTaData.passAll = false;
         var _loc1_:PA_TA_STATE = PaTaData.dataList[0];
         PaTaData.curFloor = m_selectFloor * 5 + 1;
         Send.sendEnterPass(1020307,_loc1_.passId,PaTaData.curFloor);
      }
      
      public function onClose(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      private function setGray(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            if(_loc2_ <= (param1 - 1) / 5)
            {
               SimpleButton(m_main["f_floor" + _loc2_]).filters = [];
               SimpleButton(m_main["f_floor" + _loc2_]).mouseEnabled = true;
            }
            else
            {
               SimpleButton(m_main["f_floor" + _loc2_]).filters = ColorTool.FILTER_GREY_COLOR;
               SimpleButton(m_main["f_floor" + _loc2_]).mouseEnabled = false;
            }
            _loc2_++;
         }
      }
   }
}

