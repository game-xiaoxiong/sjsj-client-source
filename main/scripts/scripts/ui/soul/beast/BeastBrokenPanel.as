package ui.soul.beast
{
   import cfg.Global;
   import data.GameData;
   import data.beast.BeastLvlXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.soul.Send;
   import newFunc.animalCamp.AnimalCampDataControl;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class BeastBrokenPanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_btnBroke:SimpleButton;
      
      private var m_itemVec:Vector.<F_absGrid>;
      
      private var m_lvlXml:Object;
      
      private var _soulSlotData:SoulSlotData;
      
      private var m_canBroken:Boolean;
      
      public function BeastBrokenPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_Beast_Broken") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_btnClose = m_content["fla_btnBroken"];
         m_btnClose.addEventListener("click",onBtnBrokenClicked);
         m_itemVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ < 5)
         {
            _loc2_ = new F_absGrid(_loc1_,m_content["fla_itemGrid" + _loc1_]);
            m_itemVec.push(_loc2_);
            _loc1_++;
         }
         resetAfterLoad();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "SoulInfoPanel";
         m_className = "SJ_Beast_Broken";
      }
      
      private function onBtnBrokenClicked(param1:MouseEvent) : void
      {
         if(!this.m_canBroken)
         {
            PromptControl.getInstance().autoDestroyText("突破材料不足");
            return;
         }
         Send.sendBeastBroken(SoulModel.getInstance().getCurSoulId(),_soulSlotData.ball.itemId);
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      public function refresh(param1:Array) : void
      {
         var _loc5_:F_absGrid = null;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         _soulSlotData = SoulModel.getInstance().getSoul(SoulModel.getInstance().getCurSoulId());
         var _loc4_:BeastLvlXmlData = SoulModel.getInstance().getBeastLvl().getValue(param1[3]);
         this.m_canBroken = true;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc5_ = m_itemVec[_loc3_];
            _loc2_ = _loc4_.breakCostParam[_loc3_];
            if(_loc2_ && _loc2_.length > 0)
            {
               _pd = GameData.g_propList.getProp(_loc2_[0]);
               _own = AnimalCampDataControl.getInstance().getBeastMaterialCount(int(_loc2_[0]));
               _loc5_.addOrUpdateIcon(_pd);
               _loc5_.setForceIconText(_own + "/" + _loc2_[1]);
               if(_own >= int(_loc2_[1]))
               {
                  _loc5_.content.filters = null;
               }
               else
               {
                  this.m_canBroken = false;
                  _loc5_.content.filters = ColorTool.FILTER_GREY_COLOR;
               }
            }
            else
            {
               _loc5_.content.filters = null;
               _loc5_.addOrUpdateIcon(null);
               _loc5_.setForceIconText("");
            }
            _loc3_++;
         }
      }
   }
}

