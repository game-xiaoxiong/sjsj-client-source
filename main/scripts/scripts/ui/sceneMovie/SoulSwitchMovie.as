package ui.sceneMovie
{
   import animation.ITween;
   import animation.MultiAnimation;
   import cfg.Global;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.text.TextField;
   import ui.base.UIFactory;
   import ui.newSoulSkill.SoulSkillControl;
   import utils.DisplayTool;
   import utils.TextFieldUtil;
   
   public class SoulSwitchMovie extends EventDispatcher implements ITween
   {
      
      private static var m_instance:SoulSwitchMovie;
      
      private const NAMEX:int = 450;
      
      private const NAMEY:int = 315;
      
      private var m_soulName:TextField;
      
      private var m_nameBitmap:Bitmap;
      
      private var m_fightIcon:Bitmap;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_container:DisplayObjectContainer;
      
      private var m_animation:MultiAnimation;
      
      private var m_value:Array;
      
      private var m_tweenArr:Array;
      
      private var m_currentTime:int;
      
      private var m_soulData:SoulAvatarData;
      
      private var m_bIsShowMovie:Boolean;
      
      private var m_iShowSoul:int;
      
      private var m_strIsDes:String;
      
      private var m_iSkillLeve:int;
      
      public function SoulSwitchMovie()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : SoulSwitchMovie
      {
         if(!m_instance)
         {
            m_instance = new SoulSwitchMovie();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         var _loc1_:GlowFilter = new GlowFilter(13434624,1,2,2,3);
         var _loc2_:GlowFilter = new GlowFilter(0,1,5,5,3);
         m_soulName = TextFieldUtil.getCenterTextField(13434624,40);
         m_soulName.filters = [_loc1_,_loc2_];
         m_nameBitmap = new Bitmap();
         m_container = new Sprite();
         m_fightIcon = UIFactory.getBitmap("SJ_Soul_SwitchEffect");
         m_soulAvatar = new ResetBitmap();
         m_container.addChild(m_fightIcon);
         m_tweenArr = [];
         m_value = [[1],[175],[525]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_nameBitmap,"scaleX",5,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_nameBitmap,"scaleY",5,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[1,0],[175,175],[525,1050]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_nameBitmap,"alpha",0,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[450],[175],[525]];
         m_animation = new MultiAnimation();
         m_animation.isCenterXY(true);
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_nameBitmap,"x",450,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[315,315 - 100],[175,175],[525,1050]];
         m_animation = new MultiAnimation();
         m_animation.isCenterXY(true);
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_nameBitmap,"y",315,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[200],[350],[0]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_fightIcon,"x",-m_fightIcon.width,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[-50,800],[105,245],[1400,0]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_container,"x",0,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[1],[175],[350]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_soulAvatar,"alpha",0,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[1],[175],[350]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_soulAvatar,"scaleX",3,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
         m_value = [[1],[175],[350]];
         m_animation = new MultiAnimation();
         m_animation.tweenType = 1;
         m_animation.setTweenValue(m_soulAvatar,"scaleY",3,m_value[0],m_value[1],m_value[2]);
         m_tweenArr.push(m_animation);
      }
      
      public function start(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc2_:String = null;
         if(staticCFG.currentFightArea != 0)
         {
            return;
         }
         var _loc4_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         if(_loc4_.ball != null)
         {
            _loc5_ = int(_loc4_.ball.avatarResId);
         }
         else
         {
            _loc5_ = int(_loc4_.itemId);
         }
         m_soulData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc5_);
         if(_loc4_.ball.soulRebirth > 0)
         {
            m_soulName.text = "<转生>" + m_soulData.name + "出战";
         }
         else
         {
            m_soulName.text = m_soulData.name + "出战";
         }
         if(m_nameBitmap.bitmapData)
         {
            m_nameBitmap.bitmapData.dispose();
         }
         var _loc3_:Matrix = new Matrix();
         _loc3_.tx = m_soulName.width / 2;
         m_nameBitmap.bitmapData = new BitmapData(m_soulName.width + 100,m_soulName.height,true,1193046);
         m_nameBitmap.bitmapData.draw(m_soulName,_loc3_);
         m_nameBitmap.alpha = 0;
         m_nameBitmap.scaleX = 5;
         m_nameBitmap.scaleY = 5;
         m_nameBitmap.y = 450 - m_nameBitmap.height / 2;
         m_nameBitmap.x = 315 - m_nameBitmap.width / 2;
         if(_loc4_.ball.soulSkinItem > 0)
         {
            _loc2_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc4_.ball.id).avatarFight;
            m_soulAvatar.getBitmapDataByStr(_loc2_ + "_" + _loc4_.ball.soulSkinItem,16);
         }
         else
         {
            m_soulAvatar.getBitmapDataByStr(m_soulData.avatarFight,16);
         }
         m_soulAvatar.alpha = 0;
         m_soulAvatar.scaleX = 5;
         m_soulAvatar.scaleY = 5;
         m_fightIcon.y = 310;
         m_fightIcon.x = -m_fightIcon.width;
         resetAnimation();
         Global.g_SceneManager.addChildToScene(m_container,9);
         Global.g_SceneManager.addChildToScene(m_soulAvatar,9);
         Global.g_SceneManager.addChildToScene(m_nameBitmap,9);
         TweenControl.getInstance().addTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:MultiAnimation = null;
         for each(_loc2_ in m_tweenArr)
         {
            _loc2_.refresh(param1);
         }
         this.refreshAvater(param1);
         if(m_currentTime > 2100)
         {
            setCompleted();
         }
      }
      
      private function setCompleted() : void
      {
         TweenControl.getInstance().removeTween(this);
         DisplayTool.removeFromStage(m_container);
         DisplayTool.removeFromStage(m_soulAvatar);
         DisplayTool.removeFromStage(m_nameBitmap);
         m_currentTime = 0;
      }
      
      public function resetAnimation() : void
      {
         var _loc1_:MultiAnimation = null;
         for each(_loc1_ in m_tweenArr)
         {
            _loc1_.reset();
         }
         m_currentTime = 0;
      }
      
      private function refreshAvater(param1:int) : void
      {
         m_currentTime += param1;
         if(m_currentTime > 525 && m_soulAvatar.parent != m_container)
         {
            DisplayTool.removeFromStage(m_soulAvatar);
            m_container.addChildAt(m_soulAvatar,0);
         }
         m_soulAvatar.x = 460 - m_soulAvatar.width / 2 + m_soulData.avatarX;
         m_soulAvatar.y = 350 - m_soulAvatar.height;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function startUseSkill() : void
      {
         if(staticCFG.currentFightArea != 0)
         {
            resetSign();
            return;
         }
         if(m_iSkillLeve == 6)
         {
            SoulSkillControl.getInstance().onShowSixSkill();
            resetSign();
            return;
         }
         m_soulData = DataSoulAvatarControl.getInstance().getSoulAvata(this.m_iShowSoul);
         if(m_soulData == null)
         {
            resetSign();
            return;
         }
         m_soulName.text = this.m_strIsDes;
         if(m_nameBitmap.bitmapData)
         {
            m_nameBitmap.bitmapData.dispose();
         }
         var _loc1_:Matrix = new Matrix();
         _loc1_.tx = m_soulName.width / 2;
         m_nameBitmap.bitmapData = new BitmapData(m_soulName.width + 100,m_soulName.height,true,1193046);
         m_nameBitmap.bitmapData.draw(m_soulName,_loc1_);
         m_nameBitmap.alpha = 0;
         m_nameBitmap.scaleX = 5;
         m_nameBitmap.scaleY = 5;
         m_nameBitmap.y = 450 - m_nameBitmap.height / 2;
         m_nameBitmap.x = 315 - m_nameBitmap.width / 2;
         m_soulAvatar.getBitmapDataByStr(m_soulData.avatarFight,16);
         m_soulAvatar.alpha = 0;
         m_soulAvatar.scaleX = 5;
         m_soulAvatar.scaleY = 5;
         m_fightIcon.y = 310;
         m_fightIcon.x = -m_fightIcon.width;
         resetAnimation();
         Global.g_SceneManager.addChildToScene(m_container,10);
         Global.g_SceneManager.addChildToScene(m_soulAvatar,10);
         Global.g_SceneManager.addChildToScene(m_nameBitmap,10);
         TweenControl.getInstance().addTween(this);
         resetSign();
      }
      
      private function resetSign() : void
      {
         m_bIsShowMovie = false;
         m_iShowSoul = 0;
         m_strIsDes = "";
         m_iSkillLeve = 0;
      }
      
      public function get bIsShowMovie() : Boolean
      {
         return m_bIsShowMovie;
      }
      
      public function set bIsShowMovie(param1:Boolean) : void
      {
         m_bIsShowMovie = param1;
      }
      
      public function get iShowSoul() : int
      {
         return m_iShowSoul;
      }
      
      public function set iShowSoul(param1:int) : void
      {
         m_iShowSoul = param1;
      }
      
      public function get strIsDes() : String
      {
         return m_strIsDes;
      }
      
      public function setSkillData(param1:String, param2:int) : void
      {
         m_strIsDes = param1;
         m_iSkillLeve = param2;
      }
   }
}

