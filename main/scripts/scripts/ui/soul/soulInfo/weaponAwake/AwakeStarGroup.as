package ui.soul.soulInfo.weaponAwake
{
   import cfg.Global;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import uiComponent.tip.F_itemTip;
   
   public class AwakeStarGroup
   {
      
      private var m_starTween:MovieClip;
      
      private var m_starVec:Vector.<MovieClip>;
      
      private var m_uiStarNum:int = -1;
      
      public function AwakeStarGroup()
      {
         super();
         m_starVec = new Vector.<MovieClip>();
         m_starTween = Global.g_ResourcesManager.getResForDisObj("SoulInfoPanel_StarTween_Mc") as MovieClip;
      }
      
      public function updateStarNum(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         m_uiStarNum = param1;
         _loc2_ = 0;
         while(_loc2_ < param1)
         {
            updateTips(m_starVec[_loc2_]);
            m_starVec[_loc2_].gotoAndStop(2);
            _loc2_++;
         }
         _loc3_ = param1;
         while(_loc3_ < m_starVec.length)
         {
            updateTips(m_starVec[_loc3_]);
            m_starVec[_loc3_].gotoAndStop(1);
            _loc3_++;
         }
      }
      
      private function updateTips(param1:MovieClip) : void
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc3_:F_itemTip = new F_itemTip(param1);
         _loc2_ = GameData.g_soulKeyBox.getValue(SoulModel.getInstance().curShowSoul.itemId);
         if(_loc2_.awakeMode == 1)
         {
            _loc3_.tipContent = "五星解锁觉醒技能";
         }
         else
         {
            _loc2_ = SoulModel.getInstance().getAttrKeyBox().getValue(SoulModel.getInstance().curShowSoul.itemId);
            if(_loc2_)
            {
               if(_loc2_.awakeSkill > 0)
               {
                  _loc3_.tipContent = "五星解锁" + GameData.g_skillAll.getSkill(_loc2_.awakeSkill).name + "技能";
               }
               else
               {
                  _loc3_.tipContent = "";
               }
            }
         }
      }
      
      public function addStarTween() : void
      {
         var _loc1_:MovieClip = m_starVec[m_uiStarNum - 1];
         m_starTween.gotoAndStop(1);
         m_starTween.x = _loc1_.x;
         m_starTween.y = _loc1_.y;
         _loc1_.parent.addChild(m_starTween);
         m_starTween.addEventListener("enterFrame",onTweenEnterFrame);
         m_starTween.gotoAndPlay(1);
      }
      
      private function onTweenEnterFrame(param1:Event) : void
      {
         if(m_starTween.currentFrame == m_starTween.totalFrames)
         {
            m_starVec[m_uiStarNum - 1].gotoAndStop(2);
            m_starTween.removeEventListener("enterFrame",onTweenEnterFrame);
            m_starVec[m_uiStarNum - 1].parent.removeChild(m_starTween);
            m_starTween.gotoAndStop(1);
         }
      }
      
      public function push(param1:MovieClip) : void
      {
         m_starVec.push(param1);
         param1.gotoAndStop(1);
      }
   }
}

