package render.sceneEffect
{
   import animation.BaseTween;
   import animation.ITween;
   import animation.ITweenAnimation;
   import cfg.Global;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.catchCat.CatchCatCheck;
   import control.player.me.SkillMeActControl;
   import control.sceneAnimation.SceneAnimationControl;
   import control.skill.SkillActControl;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import net.protocol.pass.Send;
   import ui.shortcut.ShortcutControl;
   
   public class DoubleHitEffect extends Sprite implements ITween
   {
      
      private static var m_doubleHit:DoubleHitEffect;
      
      private var m_doublebit:Bitmap;
      
      private var m_doubleNum:Bitmap;
      
      private var m_hitNum:int = 0;
      
      private var m_maxHitNum:int = 0;
      
      private var m_bShow:Boolean = false;
      
      private var m_bit:Boolean = true;
      
      private var m_deleteHit:Boolean = true;
      
      private var m_isStart:Boolean = true;
      
      private var m_oneSecond:int = 0;
      
      private var m_numBitmap:BitmapData;
      
      private var m_tween:ITweenAnimation;
      
      private var m_tweenNum:ITweenAnimation;
      
      private var m_md5:String;
      
      public function DoubleHitEffect()
      {
         super();
         if(m_doubleHit)
         {
            throw Error("单列");
         }
         init();
      }
      
      public static function getInstance() : DoubleHitEffect
      {
         if(!m_doubleHit)
         {
            m_doubleHit = new DoubleHitEffect();
         }
         return m_doubleHit;
      }
      
      private function init() : void
      {
         m_md5 = CatchCatCheck.getInstance().abc(m_maxHitNum);
         m_tween = new BaseTween();
         m_tweenNum = new BaseTween();
         m_numBitmap = Global.g_ResourcesManager.getResForBitmap("SJ_Common_Hit_Number");
         m_doublebit = new Bitmap(Global.g_ResourcesManager.getResForBitmap("SJ_Common_Hit_Zhan"));
         m_doubleNum = new Bitmap();
         m_doubleNum.alpha = 0;
         m_doublebit.alpha = 0;
         TweenControl.getInstance().addTween(this);
         Global.g_SceneManager.addChildToScene(m_doublebit,8);
         Global.g_SceneManager.addChildToScene(m_doubleNum,8);
      }
      
      public function getDoubleHitNum() : int
      {
         return m_hitNum;
      }
      
      public function doubleHit(param1:int) : void
      {
         var _loc2_:SoulSlotXmlData = null;
         if(GameData.g_id != param1)
         {
            return;
         }
         m_bShow = true;
         m_deleteHit = true;
         m_isStart = true;
         m_hitNum = m_hitNum + 1;
         if(CatchCatCheck.getInstance().checkCheat(m_maxHitNum,m_md5))
         {
            m_maxHitNum = 5;
         }
         if(m_hitNum > m_maxHitNum)
         {
            m_maxHitNum = m_hitNum;
            m_md5 = CatchCatCheck.getInstance().abc(m_maxHitNum);
            Global.g_LocalEvents.dispatchEvent(new GameEvent("MAX_HIT_NUM_CHANGE"));
         }
         if(ShortcutControl.getInstance().getShortcutView().isShowComboSkill())
         {
            if(GameData.me.soulID != 10201)
            {
               _loc2_ = SoulModel.getInstance().getAttrKeyBox().getValue(GameData.me.soulID);
               if(_loc2_ && _loc2_.doubleHitTriggerHSkill)
               {
                  if(SkillMeActControl.getInstance().checkHSkillCanAttack(_loc2_.hKeySkillId))
                  {
                     SkillActControl.getInstance().stopComboTime = 1100;
                     ShortcutControl.getInstance().getShortcutView().showComboEffect(true);
                  }
               }
            }
         }
      }
      
      public function sendMaxHitNum() : void
      {
         if(staticCFG.currentFightArea == 5 || SceneAnimationControl.getInstance().m_state == 2)
         {
            Send.sendHitNum(m_maxHitNum,1);
         }
         else
         {
            Global.g_LocalEvents.addEventListener("SLOW_DOWN_ANIMATION_OVER",onAnimationOver);
         }
      }
      
      private function onAnimationOver(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",onAnimationOver);
         Send.sendHitNum(m_maxHitNum,1);
      }
      
      public function get maxHitNum() : int
      {
         return m_maxHitNum;
      }
      
      public function resetMaxHitNum() : void
      {
         m_maxHitNum = 0;
         m_md5 = CatchCatCheck.getInstance().abc(m_maxHitNum);
         Global.g_LocalEvents.dispatchEvent(new GameEvent("MAX_HIT_NUM_CHANGE"));
      }
      
      public function refresh(param1:int) : void
      {
         if(staticCFG.GameArea == 1)
         {
            m_doubleNum.alpha = 0;
            m_doublebit.alpha = 0;
            return;
         }
         if(m_isStart)
         {
            m_oneSecond += param1;
         }
         updataDoubleHit();
      }
      
      private function updataDoubleHit() : void
      {
         if(m_oneSecond <= 1000)
         {
            if(m_hitNum >= 2)
            {
               if(m_bShow == true)
               {
                  showHitEffect();
                  m_oneSecond = 0;
               }
               m_bShow = false;
            }
         }
         else if(m_oneSecond > 1000)
         {
            if(m_deleteHit)
            {
               m_isStart = false;
               m_hitNum = 0;
               m_oneSecond = 0;
            }
            m_deleteHit = false;
         }
         if(m_deleteHit == false)
         {
            stopReflesh();
         }
      }
      
      private function stopReflesh() : void
      {
         if(m_doublebit.alpha <= 0)
         {
            return;
         }
         m_bit = true;
         m_doublebit.y -= 3;
         m_doubleNum.y -= 3;
         m_doublebit.alpha -= 0.2;
         m_doubleNum.alpha -= 0.2;
      }
      
      private function showHitEffect() : void
      {
         m_doubleNum.alpha = 1;
         m_doublebit.alpha = 1;
         var _loc1_:Number = 990;
         var _loc8_:Number = 220;
         var _loc5_:Number = 6;
         var _loc3_:String = Math.abs(m_hitNum).toString();
         var _loc2_:int = m_numBitmap.width / 10;
         var _loc6_:int = m_numBitmap.height;
         var _loc4_:BitmapData = new BitmapData(_loc3_.length * (_loc2_ - _loc5_),_loc6_,true,16711935);
         var _loc7_:int = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc4_.copyPixels(m_numBitmap,new Rectangle(int(_loc3_.charAt(_loc7_)) * _loc2_,0,_loc2_,_loc6_),new Point(_loc7_ * (_loc2_ - _loc5_) - _loc5_ / 2,0),null,null,true);
            _loc7_++;
         }
         m_doubleNum.bitmapData = _loc4_;
         m_doubleNum.x = _loc1_;
         m_doubleNum.y = _loc8_;
         m_tweenNum.destroy();
         TweenControl.getInstance().addTween(m_tween);
         m_tweenNum.tweenType = 3;
         m_tweenNum.start(m_doubleNum,"x",_loc1_,_loc1_ - m_doubleNum.width - 100,60,0);
         if(m_bit == true)
         {
            m_doublebit.x = int(m_doubleNum.x + m_doubleNum.width - 10);
            m_doublebit.y = m_doubleNum.y - (m_doublebit.height - m_doubleNum.height) / 2;
            m_tween.destroy();
            TweenControl.getInstance().addTween(m_tweenNum);
            m_tween.tweenType = 3;
            m_tween.start(m_doublebit,"x",_loc1_,_loc1_ - 100,50,0);
         }
         m_bit = false;
      }
      
      public function get complete() : Boolean
      {
         return true;
      }
      
      public function destroy() : void
      {
      }
   }
}

