package func.ThirteenHours.TimeTravelCorridor
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import uiComponent.F_displayPlugin;
   
   public class AvatarItem extends F_displayPlugin
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_from:int;
      
      private var m_list:Array;
      
      private var m_mcHead:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_btnCancle:SimpleButton;
      
      private var m_txtLv:TextField;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcBar:MovieClip;
      
      private var m_btnAdd:SimpleButton;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,40,40,6,1,true)];
      
      private var m_soulId:int = 0;
      
      private var m_slotState:Array = [0,0,0,0];
      
      private var m_prop:PropBaseData;
      
      public function AvatarItem(param1:MovieClip, param2:int, param3:int)
      {
         super(param1);
         m_content = param1;
         m_index = param2;
         m_from = param3;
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
         m_txtLv = m_content["fla_txtlv"];
         m_txtLv.text = "";
         m_txtLv.visible = false;
         m_mcProgress = m_content["fla_mcProgress"];
         m_mcProgress.visible = false;
         m_mcBar = m_mcProgress["fla_mcBar"];
         m_btnAdd = m_content["fla_btnAdd"];
      }
      
      private function RegisterEvent() : void
      {
         m_mcHead.addEventListener("click",OnBtnAddClicked);
         m_btnAdd.addEventListener("click",OnBtnAddClicked);
         m_btnCancle.addEventListener("click",OnBtnCancleClicked);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         TimeTravelCorridorControl.getInstance().m_selectSouList = [0,0,0,0];
         m_list = TimeTravelCorridorControl.getInstance().m_soulList;
         m_mcProgress.visible = false;
         m_btnCancle.visible = false;
         m_soulAvatar.getBitmapDataByStr("");
         m_txtLv.text = "";
         this.setHp(100,100);
         _loc1_ = 0;
         while(_loc1_ < m_list.length)
         {
            if(m_index + 1 == m_list[_loc1_][2])
            {
               _loc2_ = GameData.g_goodsList.getItem(m_list[_loc1_][0]);
               this.selectSoul(_loc2_);
               m_mcProgress.visible = m_from != 3;
               this.setHp(m_list[_loc1_][1],100);
            }
            m_slotState[m_list[_loc1_][2] - 1] = 1;
            _loc1_++;
         }
         this.isShowCancle();
      }
      
      private function isShowCancle() : void
      {
         var _loc2_:int = 0;
         if(m_from != 3)
         {
            return;
         }
         var _loc1_:Array = TimeTravelCorridorControl.getInstance().m_selectSouList;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_btnCancle.visible = m_slotState[m_index] == 0 && _loc1_[m_index] != 0;
            _loc2_++;
         }
      }
      
      private function OnBtnAddClicked(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         var _loc6_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:PropBaseData = null;
         if(m_from == 2 || m_from == 4)
         {
            TimeTravelCorridorControl.getInstance().setSoltId(m_index + 1);
         }
         if(m_from == 1)
         {
            if(m_list.length > 0)
            {
               _loc4_ = 0;
               while(_loc4_ < m_list.length)
               {
                  if(m_index + 1 == m_list[_loc4_][2])
                  {
                     return;
                  }
                  _loc4_++;
               }
            }
            TimeTravelCorridorControl.getInstance().openSelectSoulPanel();
         }
         else if(m_from == 3)
         {
            if(m_list.length > 0)
            {
               _loc4_ = 0;
               while(_loc4_ < m_list.length)
               {
                  if(m_index + 1 == m_list[_loc4_][2])
                  {
                     return;
                  }
                  _loc4_++;
               }
            }
            _loc6_ = GameData.g_goodsList.getAllSoulItems(false);
            _loc2_ = [];
            _loc3_ = 0;
            while(_loc3_ < _loc6_.length)
            {
               _loc5_ = _loc6_[_loc3_];
               if(!_loc5_.stagePayOver && !_loc5_.veteranOver)
               {
                  _loc2_.push(_loc6_[_loc3_]);
               }
               _loc3_++;
            }
            ChooseSoulPanel.getInstance().resetData(_loc2_,"");
            openChooseSoulPanel();
         }
      }
      
      private function openChooseSoulPanel() : void
      {
         ChooseSoulPanel.getInstance().x = 380;
         ChooseSoulPanel.getInstance().y = 40;
         ChooseSoulPanel.getInstance().openChooseSoulPanel(selectSoul);
      }
      
      private function selectSoul(param1:PropBaseData) : void
      {
         m_prop = param1;
         soulId = param1.itemId;
         TimeTravelCorridorControl.getInstance().m_selectSouList[m_index] = param1;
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
            if(m_from == 1)
            {
               m_soulAvatar.x = 10;
               m_soulAvatar.y = 10;
               m_soulAvatar.getBitmapDataByStr(_loc2_.smallCircleBattleAvatar,15);
            }
            else
            {
               m_soulAvatar.x = -15;
               m_soulAvatar.y = -15;
               m_soulAvatar.getBitmapDataByStr(_loc2_.circleBattleAvatar,15);
            }
            m_txtLv.text = "Lv." + m_prop.soulBallLv;
            m_txtLv.visible = true;
         }
      }
      
      public function clearAvatar() : void
      {
         soulId = 0;
         TimeTravelCorridorControl.getInstance().m_selectSouList[m_index] = 0;
         m_soulAvatar.bitmapData = null;
         m_txtLv.text = "";
         m_txtLv.visible = false;
         m_btnCancle.visible = false;
      }
      
      public function clearSelectEff() : void
      {
         if(m_index + 1 != TimeTravelCorridorControl.getInstance().m_soltId)
         {
            m_content.filters = null;
         }
         else
         {
            m_content.filters = filter;
         }
      }
      
      public function resetData() : void
      {
         soulId = 0;
         m_list = [];
         TimeTravelCorridorControl.getInstance().m_selectSouList[m_index] = 0;
         m_soulAvatar.bitmapData = null;
         m_soulAvatar.getBitmapDataByStr("");
         m_txtLv.text = "";
         m_txtLv.visible = false;
         m_btnCancle.visible = false;
      }
      
      private function setHp(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         _loc5_ = 0;
         _loc4_ = 0;
         if(m_from == 1)
         {
            _loc3_ = -39;
            _loc5_ = -2;
            if(m_mcBar)
            {
               _loc4_ = _loc3_ + Math.floor((_loc5_ - _loc3_) * param1 / param2);
               m_mcBar.x = _loc4_;
            }
         }
         else
         {
            _loc3_ = -84;
            _loc5_ = 3;
            if(m_mcBar)
            {
               _loc4_ = _loc3_ + Math.floor((_loc5_ - _loc3_) * param1 / param2);
               m_mcBar.x = _loc4_;
            }
         }
      }
   }
}

