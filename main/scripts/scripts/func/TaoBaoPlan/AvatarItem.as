package func.TaoBaoPlan
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropBaseData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import uiComponent.F_displayPlugin;
   
   public class AvatarItem extends F_displayPlugin
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_cardIndex:int;
      
      private var m_carQuality:int;
      
      private var m_cardRewardState:int;
      
      private var m_leftTime:int;
      
      private var m_mcHead:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_btnCancle:SimpleButton;
      
      private var m_soulId:int = 0;
      
      private var m_data:Array;
      
      private var m_slotState:Array = [0,0,0];
      
      public function AvatarItem(param1:MovieClip, param2:int, param3:int)
      {
         super(param1);
         m_content = param1;
         m_index = param2;
         m_cardIndex = param3;
         initUI();
         RegisterEvent();
      }
      
      private function initUI() : void
      {
         m_soulAvatar = new ResetBitmap();
         m_mcHead = m_content["fla_mcAvatar"];
         m_mcAvatarHolder = m_mcHead["fla_mcAvatarHolder"] as MovieClip;
         m_mcAvatarHolder.addChild(this.m_soulAvatar);
         m_btnCancle = m_content["fla_btnCancle"];
         m_btnCancle.visible = false;
         m_soulAvatar.x = 8;
         m_soulAvatar.y = 8;
      }
      
      private function RegisterEvent() : void
      {
         m_mcHead.addEventListener("click",OnBtnAddClicked);
         m_btnCancle.addEventListener("click",OnBtnCancleClicked);
      }
      
      public function update(param1:Array, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:PropBaseData = null;
         m_btnCancle.visible = false;
         m_leftTime = param4;
         m_soulAvatar.bitmapData = null;
         m_soulAvatar.getBitmapDataByStr("");
         m_data = param1;
         m_carQuality = param2;
         m_cardRewardState = param3;
         if(m_data != null)
         {
            _loc5_ = GameData.g_goodsList.getItem(m_data[m_index]);
            if(_loc5_ != null)
            {
               this.selectSoul(_loc5_);
            }
         }
      }
      
      private function isShowCancle() : void
      {
         var _loc2_:int = 0;
         if(m_data.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < m_data.length)
            {
               if(m_data[_loc2_] != "")
               {
                  m_slotState[m_index] = 1;
               }
               _loc2_++;
            }
         }
         var _loc1_:Array = [];
         switch(m_cardIndex - 1)
         {
            case 0:
               _loc1_ = TaoBaoPlanControl.getInstance().m_selectSouList1;
               break;
            case 1:
               _loc1_ = TaoBaoPlanControl.getInstance().m_selectSouList2;
               break;
            case 2:
               _loc1_ = TaoBaoPlanControl.getInstance().m_selectSouList3;
               break;
            case 3:
               _loc1_ = TaoBaoPlanControl.getInstance().m_selectSouList4;
         }
         m_btnCancle.visible = m_slotState[m_index] != 1 && _loc1_[m_index] != 0;
      }
      
      private function OnBtnAddClicked(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc4_:PropBaseData = null;
         if(m_data.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < m_data.length)
            {
               if(m_data[_loc3_] != "")
               {
                  return;
               }
               _loc3_++;
            }
         }
         var _loc5_:Array = GameData.g_goodsList.getAllSoulItems(false);
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc3_];
            if(!_loc4_.stagePayOver && !_loc4_.veteranOver)
            {
               _loc2_.push(_loc5_[_loc3_]);
            }
            _loc3_++;
         }
         ChooseSoulPanel.getInstance().resetData(_loc2_,"");
         openChooseSoulPanel();
      }
      
      private function openChooseSoulPanel() : void
      {
         var _loc2_:int = 0;
         switch(m_cardIndex - 1)
         {
            case 0:
               ChooseSoulPanel.getInstance().x = 80;
               break;
            case 1:
               ChooseSoulPanel.getInstance().x = 260;
               break;
            case 2:
               ChooseSoulPanel.getInstance().x = -95;
               break;
            case 3:
               ChooseSoulPanel.getInstance().x = 90;
         }
         ChooseSoulPanel.getInstance().y = 40;
         var _loc3_:Array = GameData.g_goodsList.getAllSoulItems(true);
         var _loc1_:Array = [];
         for each(var _loc4_:PropBaseData in _loc3_)
         {
            SoulAttrCalculater.getInstance().calcAttr(_loc4_);
            _loc2_ = int(SoulAttrCalculater.getInstance().combat);
            if(_loc2_ >= 1800)
            {
               _loc1_.push(_loc4_);
            }
         }
         ChooseSoulPanel.getInstance().resetData(_loc1_,"");
         ChooseSoulPanel.getInstance().openChooseSoulPanel(selectSoul);
      }
      
      private function selectSoul(param1:PropBaseData) : void
      {
         soulId = param1.itemId;
         switch(m_cardIndex - 1)
         {
            case 0:
               TaoBaoPlanControl.getInstance().m_selectSouList1[m_index] = param1.specId;
               break;
            case 1:
               TaoBaoPlanControl.getInstance().m_selectSouList2[m_index] = param1.specId;
               break;
            case 2:
               TaoBaoPlanControl.getInstance().m_selectSouList3[m_index] = param1.specId;
               break;
            case 3:
               TaoBaoPlanControl.getInstance().m_selectSouList4[m_index] = param1.specId;
         }
         this.isShowCancle();
         ChooseSoulPanel.getInstance().hide();
      }
      
      private function OnBtnCancleClicked(param1:MouseEvent) : void
      {
         this.clearAvatar();
      }
      
      public function get soulId() : int
      {
         return m_soulId;
      }
      
      public function set soulId(param1:int) : void
      {
         var _loc2_:SoulAvatarData = null;
         m_soulId = param1;
         if(m_soulId == 0 || m_soulId < 0)
         {
            m_soulAvatar.bitmapData = null;
            m_soulAvatar.getBitmapDataByStr("");
         }
         else
         {
            _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(m_soulId);
            m_soulAvatar.getBitmapDataByStr(_loc2_.smallCircleBattleAvatar,15);
         }
      }
      
      public function clearAvatar() : void
      {
         m_btnCancle.visible = false;
         soulId = 0;
         switch(m_cardIndex - 1)
         {
            case 0:
               TaoBaoPlanControl.getInstance().m_selectSouList1[m_index] = 0;
               break;
            case 1:
               TaoBaoPlanControl.getInstance().m_selectSouList2[m_index] = 0;
               break;
            case 2:
               TaoBaoPlanControl.getInstance().m_selectSouList3[m_index] = 0;
               break;
            case 3:
               TaoBaoPlanControl.getInstance().m_selectSouList4[m_index] = 0;
         }
      }
   }
}

