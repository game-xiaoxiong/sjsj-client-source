package ui.soul.soulInfo.weaponSoul.soulTreasure
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.soul.SoulControl;
   import ui.soul.SoulPanel;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_GridPack;
   import uiComponent.text.F_label;
   
   public class SoulTreasureBackpackSmallPanel extends F_displayPlugin
   {
      
      private static const NUM_OF_ONE_PAGE:int = 10;
      
      private var m_mcMainView:MovieClip;
      
      private var m_kParent:SoulPanel;
      
      private var m_vecTreasure:Vector.<F_GridPack>;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_txtPage:F_label;
      
      private var m_btnGetTreasure:SimpleButton;
      
      private var m_btnClost:SimpleButton;
      
      private var m_iPage:int;
      
      private var m_iMaxPage:int;
      
      private var m_arrList:Array;
      
      private var m_iPosition:int;
      
      public function SoulTreasureBackpackSmallPanel(param1:MovieClip, param2:SoulPanel)
      {
         super(param1);
         m_mcMainView = param1;
         m_kParent = param2;
         m_iPage = 1;
         m_iMaxPage = 8;
         InitUI();
         registerEvent();
      }
      
      private function InitUI() : void
      {
         var _loc1_:F_GridPack = null;
         var _loc2_:int = 0;
         m_vecTreasure = new Vector.<F_GridPack>();
         _loc2_ = 1;
         while(_loc2_ <= 10)
         {
            _loc1_ = new F_GridPack(_loc2_ - 1,m_mcMainView["fla_mcTreasure" + _loc2_]);
            _loc1_.buttonMode = true;
            _loc1_.funClcik = OnGridClicked;
            m_vecTreasure.push(_loc1_);
            _loc2_++;
         }
         m_txtPage = new F_label(m_mcMainView["fla_textPage"]);
         m_btnNextPage = m_mcMainView["fla_btnNextPage"];
         m_btnPrePage = m_mcMainView["fla_btnPrePage"];
         m_btnGetTreasure = m_mcMainView["fla_btnGetTreasure"];
         m_btnClost = m_mcMainView["fla_btnClose"];
      }
      
      private function registerEvent() : void
      {
         m_btnPrePage.addEventListener("click",OnBtnPrePageClicked);
         m_btnNextPage.addEventListener("click",OnBtnNextPageClicked);
         m_btnClost.addEventListener("click",OnBtnCloseClicked);
         m_btnGetTreasure.addEventListener("click",OnBtnGetTreasureClicked);
      }
      
      public function Update(param1:int) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:F_GridPack = null;
         var _loc4_:int = 0;
         if(m_iPosition != 0 && (m_arrList == null || param1 == 1))
         {
            ResetArray();
         }
         if(!m_arrList)
         {
            return;
         }
         var _loc5_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < 10)
         {
            _loc2_ = m_vecTreasure[_loc4_];
            _loc5_ = (m_iPage - 1) * 10 + _loc4_;
            _loc2_.lock = false;
            _loc3_ = m_arrList[_loc5_];
            _loc2_.addOrUpdateIcon(_loc3_,6,true);
            _loc4_++;
         }
         m_txtPage.text = m_iPage + "/" + m_iMaxPage;
         var _loc6_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc7_:String = _loc6_.ball.getSoulTreasure(m_iPosition);
         SoulModel.getInstance().curTreasure = GameData.g_goodsList.getItem(_loc7_);
      }
      
      public function set position(param1:int) : void
      {
         if(m_iPosition == param1)
         {
            return;
         }
         m_iPosition = param1;
         m_arrList = null;
      }
      
      private function ResetArray() : void
      {
         var _loc2_:PropBaseData = null;
         m_arrList = [];
         for each(var _loc1_:String in SoulTreasureControl.getInstance.propDic)
         {
            _loc2_ = GameData.g_goodsList.getItem(_loc1_);
            if(_loc2_.ItemKind2 - 167 + 1 == m_iPosition)
            {
               m_arrList.push(_loc2_);
            }
         }
         m_iMaxPage = (m_arrList.length - 1) / 10 + 1;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1 == false)
         {
            SoulModel.getInstance().curTreasure = null;
            for each(var _loc2_:F_GridPack in m_vecTreasure)
            {
               _loc2_.StopQualityMovie();
            }
         }
      }
      
      private function OnBtnPrePageClicked(param1:MouseEvent) : void
      {
         if(m_iPage > 1)
         {
            m_iPage = m_iPage - 1;
         }
         Update(0);
      }
      
      private function OnBtnNextPageClicked(param1:MouseEvent) : void
      {
         if(m_iPage < m_iMaxPage)
         {
            m_iPage = m_iPage + 1;
         }
         Update(0);
      }
      
      private function OnBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      private function OnBtnGetTreasureClicked(param1:MouseEvent) : void
      {
         SoulTreasureControl.getInstance.showMainPanel();
      }
      
      private function OnGridClicked(param1:int, param2:int) : void
      {
         var _loc7_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         if(m_arrList == null)
         {
            return;
         }
         var _loc3_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc6_:int = (m_iPage - 1) * 10 + param1;
         var _loc4_:PropBaseData = m_arrList[_loc6_];
         if(_loc4_.treasureEquip == 1)
         {
            _loc7_ = "这个异宝已经装备到其他武魂身上了";
            _loc5_ = new PromptMsgCanCallBack(_loc7_,"系统提示",3);
            _loc5_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc5_);
            return;
         }
         if(_loc4_.ItemKind1 != 24)
         {
            _loc7_ = "这不是异宝";
            _loc5_ = new PromptMsgCanCallBack(_loc7_,"系统提示",3);
            _loc5_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc5_);
            return;
         }
         Send.equipSoulTreasure(_loc3_.slotId,_loc4_.specId);
         SoulControl.getInstance().setTreasureProp(_loc4_);
      }
   }
}

