package control
{
   import cfg.Global;
   import control.data.DataActionControl;
   import data.MonsterData;
   import data.PlayerData;
   import render.effect.Effect;
   import render.effect.EffectNumber;
   import render.effect.EffectNumberCrit;
   import render.role.MonsterDelay;
   import render.role.Player;
   import render.role.Player4Buffer;
   import render.role.Player4Story;
   import render.role.PlayerTalk;
   import render.role.RidePet;
   import render.role.VipPet;
   
   public class ObjectManager
   {
      
      private static var g_instance:ObjectManager;
      
      private var m_playerArr:Array;
      
      private var m_petArr:Array;
      
      private var m_playerDataArr:Array;
      
      private var m_playerDelayArr:Array;
      
      private var m_playerTalkArr:Array;
      
      private var m_monDelayArr:Array;
      
      private var m_monDataArr:Array;
      
      private var m_ridePetArr:Array;
      
      private var m_effVec:Vector.<Effect>;
      
      private var m_effectNumber:Vector.<EffectNumber>;
      
      private var m_effectNumberCrit:Vector.<EffectNumberCrit>;
      
      private var m_player4StoryArr:Array = [];
      
      public function ObjectManager()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : ObjectManager
      {
         if(!g_instance)
         {
            g_instance = new ObjectManager();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_playerArr = [];
         this.m_playerDataArr = [];
         this.m_playerDelayArr = [];
         this.m_playerTalkArr = [];
         this.m_monDelayArr = [];
         this.m_monDataArr = [];
         this.m_petArr = [];
         this.m_ridePetArr = [];
         m_effVec = new Vector.<Effect>();
         m_effectNumber = new Vector.<EffectNumber>();
         m_effectNumberCrit = new Vector.<EffectNumberCrit>();
      }
      
      public function getEffect() : Effect
      {
         var _loc1_:Effect = null;
         if(this.m_effVec.length > 0)
         {
            _loc1_ = this.m_effVec.pop();
         }
         else
         {
            _loc1_ = new Effect(RenderControl.getInstance());
         }
         return _loc1_;
      }
      
      public function recycleEffect(param1:Effect) : void
      {
         this.m_effVec.push(param1);
      }
      
      public function getEffectNumberCrit() : EffectNumberCrit
      {
         var _loc1_:EffectNumberCrit = null;
         if(this.m_effectNumberCrit.length > 0)
         {
            _loc1_ = this.m_effectNumberCrit.pop();
         }
         else
         {
            _loc1_ = new EffectNumberCrit(RenderControl.getInstance());
         }
         return _loc1_;
      }
      
      public function recycleEffectNumberCrit(param1:EffectNumberCrit) : void
      {
         this.m_effectNumberCrit.push(param1);
      }
      
      public function getEffectNumber() : EffectNumber
      {
         var _loc1_:EffectNumber = null;
         if(this.m_effectNumber.length > 0)
         {
            _loc1_ = this.m_effectNumber.pop();
         }
         else
         {
            _loc1_ = new EffectNumber(RenderControl.getInstance());
         }
         return _loc1_;
      }
      
      public function recycleEffectNumber(param1:EffectNumber) : void
      {
         this.m_effectNumber.push(param1);
      }
      
      public function getTalkFrame() : PlayerTalk
      {
         var _loc1_:PlayerTalk = null;
         if(this.m_playerTalkArr.length > 0)
         {
            _loc1_ = this.m_playerTalkArr.pop();
         }
         else
         {
            _loc1_ = new PlayerTalk();
         }
         _loc1_.x = 0;
         _loc1_.y = 0;
         return _loc1_;
      }
      
      public function recycleTalkFrame(param1:PlayerTalk) : void
      {
         this.m_playerTalkArr.push(param1);
      }
      
      public function getPlayer() : Player
      {
         var _loc1_:Player = null;
         if(this.m_playerArr.length > 0)
         {
            _loc1_ = this.m_playerArr.pop();
         }
         else
         {
            _loc1_ = new Player(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         }
         return _loc1_;
      }
      
      public function getPlayer4Story() : Player4Story
      {
         var _loc1_:Player4Story = null;
         if(this.m_player4StoryArr.length > 0)
         {
            _loc1_ = this.m_player4StoryArr.pop();
         }
         else
         {
            _loc1_ = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         }
         return _loc1_;
      }
      
      public function recyclePlayer4Story(param1:Player4Story) : void
      {
         param1.alpha = 1;
         param1.visible = true;
         param1.clearAllEffect();
         this.m_player4StoryArr.push(param1);
      }
      
      public function recyclePlayer(param1:Player) : void
      {
         param1.alpha = 1;
         param1.visible = true;
         param1.clearAllEffect();
         this.m_playerArr.push(param1);
      }
      
      public function getPet() : VipPet
      {
         var _loc1_:VipPet = null;
         if(this.m_petArr.length > 0)
         {
            _loc1_ = this.m_petArr.pop();
         }
         else
         {
            _loc1_ = new VipPet(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         }
         return _loc1_;
      }
      
      public function getRidePet() : RidePet
      {
         var _loc1_:RidePet = null;
         if(this.m_ridePetArr.length > 0)
         {
            _loc1_ = this.m_ridePetArr.pop();
         }
         else
         {
            _loc1_ = new RidePet(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         }
         return _loc1_;
      }
      
      public function recyclePet(param1:VipPet) : void
      {
         param1.alpha = 1;
         param1.visible = true;
         this.m_petArr.push(param1);
      }
      
      public function recycleRidePet(param1:RidePet) : void
      {
         param1.alpha = 1;
         param1.visible = true;
         this.m_ridePetArr.push(param1);
      }
      
      public function getPlayerDelay() : Player4Buffer
      {
         var _loc1_:Player4Buffer = null;
         if(this.m_playerDelayArr.length > 0)
         {
            _loc1_ = this.m_playerDelayArr.pop();
         }
         else
         {
            _loc1_ = new Player4Buffer(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         }
         return _loc1_;
      }
      
      public function recyclePlayerDelay(param1:Player4Buffer) : void
      {
         this.m_playerDelayArr.push(param1);
      }
      
      public function getPlayerData() : PlayerData
      {
         var _loc1_:PlayerData = null;
         if(this.m_playerDataArr.length > 0)
         {
            _loc1_ = this.m_playerDataArr.pop();
         }
         else
         {
            _loc1_ = new PlayerData();
         }
         return _loc1_;
      }
      
      public function recyclePlayerData(param1:PlayerData) : void
      {
         this.m_playerDataArr.push(param1);
      }
      
      public function getMonsterDelay() : MonsterDelay
      {
         var _loc1_:MonsterDelay = null;
         if(this.m_monDelayArr.length > 0)
         {
            _loc1_ = this.m_monDelayArr.pop();
         }
         else
         {
            _loc1_ = new MonsterDelay(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         }
         return _loc1_;
      }
      
      public function recycleMonDelay(param1:MonsterDelay) : void
      {
         this.m_monDelayArr.push(param1);
      }
      
      public function getMonDataDelay() : MonsterData
      {
         var _loc1_:MonsterData = null;
         if(this.m_monDataArr.length > 0)
         {
            _loc1_ = this.m_monDataArr.pop();
         }
         else
         {
            _loc1_ = new MonsterData();
         }
         return _loc1_;
      }
      
      public function recycleMonData(param1:MonsterData) : void
      {
         this.m_monDataArr.push(param1);
      }
   }
}

